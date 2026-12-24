import 'dart:convert';

import 'package:care_track_client_mobile/constants/realtime.dart';
import 'package:care_track_client_mobile/constants/texts/chat_texts.dart';
import 'package:care_track_client_mobile/constants/texts/common_texts.dart';
import 'package:care_track_client_mobile/controllers/chat/chat_live_controller.dart';
import 'package:care_track_client_mobile/controllers/chat/chat_thread_controller.dart';
import 'package:care_track_client_mobile/controllers/ui/app_toast_controller.dart';
import 'package:care_track_client_mobile/models/chat/chat_message.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/chat_harness.dart';

const key = 'Idempotency-Key';

bool isSend(RequestOptions r) => r.method == 'POST' && r.path.endsWith('/messages');

ResponseBody tooMany() => ResponseBody.fromString(
  jsonEncode({'code': 'RATE_LIMITED', 'message': 'Too many requests'}),
  429,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
    'retry-after': ['1'],
  },
);

Object? answer(RequestOptions r) {
  if (isSend(r)) return messageJson(9, clientKey: r.headers[key] as String);
  if (r.path.endsWith('/messages')) return messagesJson(const []);
  if (r.path.endsWith('/chat/conversations')) return pageJson([conversationJson('c1')]);
  return <String, dynamic>{};
}

/// Sending too fast: the message stays and goes out by itself after the wait the server names.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('over REST it goes out again after the wait with the same key, without failing', () async {
    var refusals = 1;
    final h = await chatHarness((r) => isSend(r) && refusals-- > 0 ? tooMany() : answer(r));
    addTearDown(h.container.dispose);
    h.container.listen(chatThreadProvider('c1'), (_, _) {});
    h.container.listen(appToastProvider, (_, _) {});

    await h.container.read(chatThreadProvider('c1').notifier).send('hi');
    expect(h.container.read(chatThreadProvider('c1')).outgoing.single.failed, isFalse);
    expect(h.container.read(appToastProvider)?.message, ChatTexts.waiting(1));
    expect(h.server.requests.where(isSend), hasLength(1));

    await Future<void>.delayed(const Duration(milliseconds: 1200));
    await eventually(() => expect(h.container.read(chatThreadProvider('c1')).outgoing, isEmpty));
    final keys = h.server.requests.where(isSend).map((r) => r.headers[key]).toList();
    expect(keys, hasLength(2));
    expect(keys.first, keys.last);
  });

  test('on the live channel it waits as told, and after three waits it counts as not sent', () async {
    final channel = RecordingChannel(up: true);
    final h = await chatHarness(answer, liveChannel: channel);
    addTearDown(h.container.dispose);
    h.container.listen(chatThreadProvider('c1'), (_, _) {});
    h.container.listen(appToastProvider, (_, _) {});
    h.container.listen(chatLiveProvider, (_, _) {});
    await h.container.read(chatThreadProvider('c1').notifier).send('hi');
    final clientKey = channel.published[Realtime.chatSend]!['clientKey'];
    Future<void> refuse() async {
      channel.controllers[Realtime.chatErrorsQueue]!.add({
        'code': 'RATE_LIMITED',
        'clientKey': clientKey,
        'retryAfterSeconds': 1,
      });
      await Future<void>.delayed(const Duration(milliseconds: 1100));
    }

    for (var i = 0; i < 3; i++) {
      await refuse();
      expect(channel.sent.where((frame) => frame['clientKey'] == clientKey), hasLength(i + 2));
    }
    expect(h.container.read(chatThreadProvider('c1')).outgoing.single.failed, isFalse);
    await refuse();
    expect(h.container.read(chatThreadProvider('c1')).outgoing.single.failed, isTrue);
    expect(h.container.read(appToastProvider)?.message, CommonTexts.tooManyRequests(1));
    expect(h.server.requests.where(isSend), isEmpty);
  }, timeout: const Timeout(Duration(seconds: 15)));

  test('a burst goes out in the order it was written, also what is written during the wait', () async {
    var left = 1;
    final arrived = <String>[];
    final h = await chatHarness((r) {
      if (!isSend(r)) return answer(r);
      if (left <= 0) return tooMany();
      left--;
      arrived.add((r.data as Map<String, dynamic>)['text'] as String);
      return messageJson(arrived.length, clientKey: r.headers[key] as String);
    });
    addTearDown(h.container.dispose);
    h.container.listen(chatThreadProvider('c1'), (_, _) {});
    h.container.listen(appToastProvider, (_, _) {});
    final thread = h.container.read(chatThreadProvider('c1').notifier);
    await Future.wait([for (final text in 'abcde'.split('')) thread.send(text)]);
    expect(arrived, ['a']);
    await thread.send('f');
    expect(arrived, ['a']);

    left = 2;
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    await eventually(() => expect(arrived, ['a', 'b', 'c']));
    left = 9;
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    await eventually(() => expect(arrived, ['a', 'b', 'c', 'd', 'e', 'f']));
    await eventually(() => expect(h.container.read(chatThreadProvider('c1')).outgoing, isEmpty));
  }, timeout: const Timeout(Duration(seconds: 15)));

  test('an edit the server refused keeps the text open', () async {
    var refuse = true;
    final channel = RecordingChannel(up: true);
    final h = await chatHarness((r) {
      if (r.method != 'PATCH' && r.method != 'PUT') return answer(r);
      return refuse ? tooMany() : messageJson(2);
    }, liveChannel: channel);
    addTearDown(h.container.dispose);
    h.container.listen(chatThreadProvider('c1'), (_, _) {});
    final thread = h.container.read(chatThreadProvider('c1').notifier);
    final message = ChatMessage.fromJson(messageJson(2));
    thread.setEditing(message);
    await expectLater(thread.edit(message, 'new'), throwsA(isA<DioException>()));
    expect(h.container.read(chatThreadProvider('c1')).editing?.id, 'm2');
    refuse = false;
    await thread.edit(message, 'new');
    expect(h.container.read(chatThreadProvider('c1')).editing, isNull);
  });

  test('a waiting message is not sent after signing out', () async {
    final h = await chatHarness((r) => isSend(r) ? tooMany() : answer(r));
    h.container.listen(chatThreadProvider('c1'), (_, _) {});
    await h.container.read(chatThreadProvider('c1').notifier).send('hi');
    h.container.dispose();
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    expect(h.server.requests.where(isSend), hasLength(1));
  });
}
