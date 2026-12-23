import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show KeepAliveLink;

import '../../constants/chat_constants.dart';
import '../../constants/realtime.dart';
import '../../constants/texts/chat_texts.dart';
import '../../models/chat/chat_message.dart';
import '../../models/chat/chat_thread_state.dart';
import '../../models/chat/outgoing_message.dart';
import '../../models/ui/app_toast.dart';
import '../../utilities/chat/client_key.dart';
import '../../utilities/chat/message_order.dart';
import '../../utilities/http/error_message.dart';
import '../core/service_providers.dart';
import '../ui/app_toast_controller.dart';

/// A thread's optimistic sending: the copy shown at once, live delivery with a REST fallback, retry, and settling.
mixin ChatThreadSending on Notifier<ChatThreadState> {
  KeepAliveLink? _hold;
  final _ackTimers = <String, Timer>{};

  /// How often each message has already waited because sending was too fast.
  final _waits = <String, int>{};

  /// Messages that wait because sending was too fast, oldest first; the first one goes out alone.
  var _queue = <String>[];
  Timer? _pause;

  String get conversationId;

  /// The newest message counts as read when the thread is being looked at.
  void reportSeen();

  /// Called from each build: nothing is held yet, and the timers end with the provider.
  void startSending() {
    _hold = null;
    _waits.clear();
    _queue = [];
    ref.onDispose(_cancelTimers);
  }

  void setReplyTo(ChatMessage? message) => state = state.copyWith(replyTo: () => message);

  /// Shows the message at once and sends it live, or over REST when the channel is down or no echo comes back. The
  /// server's key check means none of this can duplicate.
  Future<void> send(String text, {List<String> attachmentIds = const []}) async {
    final reply = state.replyTo;
    final outgoing = OutgoingMessage(
      clientKey: generateClientKey(),
      text: text,
      replyToId: reply?.id,
      replyText: reply?.text,
      attachmentIds: attachmentIds,
    );
    state = state.copyWith(outgoing: [...state.outgoing, outgoing], replyTo: () => null);
    _syncHold();
    await _dispatch(outgoing);
  }

  Future<void> retry(OutgoingMessage message) async {
    _waits.remove(message.clientKey);
    state = state.copyWith(
      outgoing: [for (final o in state.outgoing) o.clientKey == message.clientKey ? o.copyWith(failed: false) : o],
    );
    await _dispatch(message);
  }

  /// A confirmed or live message: replaces its optimistic copy, once, wherever it came from.
  void applyNew(ChatMessage message) {
    state = state.copyWith(
      messages: orderedMessages([...state.messages.where((m) => m.id != message.id), message]),
      outgoing: state.outgoing.where((o) => o.clientKey != message.clientKey).toList(),
    );
    _syncHold();
    reportSeen();
    _finish(message.clientKey);
  }

  /// The server wants fewer messages: this one stays on screen and goes out again after the wait, with the same key.
  /// Later ones wait behind it, so they arrive in the order they were written. False when it is not in this thread or
  /// has waited often enough; then it counts as not sent.
  bool wait(String clientKey, int seconds) {
    if (_outgoing(clientKey) == null) return false;
    final waits = _waits[clientKey] ?? 0;
    if (waits >= ChatConstants.maxWaits) {
      _fail(clientKey);
      return false;
    }
    _waits[clientKey] = waits + 1;
    _ackTimers.remove(clientKey)?.cancel();
    final waiting = {..._queue, clientKey};
    _queue = [
      for (final o in state.outgoing)
        if (waiting.contains(o.clientKey)) o.clientKey,
    ];
    if (_pause != null) return true;
    _pause = Timer(Duration(seconds: seconds), () {
      _pause = null;
      _deliverNext();
    });
    ref.read(appToastProvider.notifier).show(AppToast(message: ChatTexts.waiting(seconds)));
    return true;
  }

  OutgoingMessage? _outgoing(String clientKey) => state.outgoing.where((o) => o.clientKey == clientKey).firstOrNull;

  Future<void> _dispatch(OutgoingMessage message) async {
    if (_queue.isEmpty) return _deliver(message);
    _queue = [..._queue, message.clientKey];
  }

  void _deliverNext() {
    final next = _queue.isEmpty ? null : _outgoing(_queue.first);
    if (next != null) _deliver(next);
  }

  /// Sent or failed: its timer ends, and the one behind it may go.
  void _finish(String clientKey) {
    _waits.remove(clientKey);
    _ackTimers.remove(clientKey)?.cancel();
    if (!_queue.contains(clientKey)) return;
    _queue = [
      for (final key in _queue)
        if (key != clientKey) key,
    ];
    if (_pause == null) _deliverNext();
  }

  Future<void> _deliver(OutgoingMessage message) async {
    final sentLive = ref.read(realtimeChannelProvider).publish(Realtime.chatSend, {
      'conversationId': conversationId,
      'clientKey': message.clientKey,
      ...message.toPayload(),
    });
    if (!sentLive) return _sendOverRest(message);
    _ackTimers.remove(message.clientKey)?.cancel();
    _ackTimers[message.clientKey] = Timer(ChatConstants.ackTimeout, () {
      _ackTimers.remove(message.clientKey);
      _sendOverRest(message);
    });
  }

  Future<void> _sendOverRest(OutgoingMessage message) async {
    if (!ref.mounted) return;
    try {
      final sent = await ref
          .read(chatServiceProvider)
          .send(conversationId, body: message.toPayload(), clientKey: message.clientKey);
      if (ref.mounted) applyNew(sent);
    } catch (error) {
      if (!ref.mounted) return;
      final seconds = retryAfterSecondsOf(error);
      if (seconds == null || !wait(message.clientKey, seconds)) _fail(message.clientKey);
    }
  }

  void _fail(String clientKey) {
    state = state.copyWith(
      outgoing: [for (final o in state.outgoing) o.clientKey == clientKey ? o.copyWith(failed: true) : o],
    );
    _finish(clientKey);
  }

  void _cancelTimers() {
    for (final timer in _ackTimers.values) {
      timer.cancel();
    }
    _ackTimers.clear();
    _pause?.cancel();
    _pause = null;
  }

  /// Stays alive while anything is unsettled, so leaving the screen cannot lose a failed send or strand one in flight.
  void _syncHold() {
    if (state.outgoing.isEmpty) {
      _hold?.close();
      _hold = null;
    } else {
      _hold ??= ref.keepAlive();
    }
  }
}
