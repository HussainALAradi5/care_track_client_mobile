import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/chat/chat_message.dart';
import '../../models/chat/chat_reaction.dart';
import '../../models/chat/chat_thread_state.dart';
import '../../models/chat/message_history.dart';
import '../core/service_providers.dart';

/// What can be done to a message already in the thread: edit, delete, react, its edit history. A change always goes over
/// REST: only its answer says whether it was accepted, while a live one that came too fast gets none.
mixin ChatThreadActions on Notifier<ChatThreadState> {
  String get conversationId;

  void setEditing(ChatMessage? message) => state = state.copyWith(editing: () => message);

  void applyEdited(ChatMessage message) {
    state = state.copyWith(messages: [for (final m in state.messages) m.id == message.id ? message : m]);
  }

  void applyDeleted(String messageId) {
    state = state.copyWith(messages: [for (final m in state.messages) m.id == messageId ? m.asDeleted() : m]);
  }

  void applyReaction(String messageId, List<ChatReaction> reactions) {
    state = state.copyWith(
      messages: [for (final m in state.messages) m.id == messageId ? m.withReactions(reactions) : m],
    );
  }

  /// The composer keeps the new text until the server accepted it.
  Future<void> edit(ChatMessage message, String text) async {
    final edited = await ref.read(chatServiceProvider).edit(conversationId, message.id, text);
    if (!ref.mounted) return;
    applyEdited(edited);
    if (state.editing?.id == message.id) setEditing(null);
  }

  Future<void> remove(ChatMessage message) async {
    await ref.read(chatServiceProvider).delete(conversationId, message.id);
    if (ref.mounted) applyDeleted(message.id);
  }

  Future<void> react(ChatMessage message, String? emoji) async {
    final reactions = await ref.read(chatServiceProvider).react(conversationId, message.id, emoji);
    if (ref.mounted) applyReaction(message.id, reactions);
  }

  Future<void> toggleHistory(ChatMessage message) async {
    if (state.history?.messageId == message.id) {
      state = state.copyWith(history: () => null);
      return;
    }
    final edits = await ref.read(chatServiceProvider).history(conversationId, message.id);
    if (!ref.mounted) return;
    state = state.copyWith(
      history: () => MessageHistory(messageId: message.id, edits: edits),
    );
  }
}
