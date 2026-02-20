import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../services/api_client.dart';
import '../data/chat_repository.dart';
import '../domain/chat_message.dart';

final chatControllerProvider = StateNotifierProvider<ChatController, List<ChatMessage>>((ref) {
  final repository = ChatRepository(ApiClient(), Hive.box('offline_cache'));
  return ChatController(repository);
});

class ChatController extends StateNotifier<List<ChatMessage>> {
  ChatController(this._repository) : super([]);

  final ChatRepository _repository;
  bool loading = false;

  Future<void> init(String userId) async {
    state = _repository.loadOfflineChat(userId);
  }

  Future<void> send(String userId, String message) async {
    loading = true;
    state = [
      ...state,
      ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: message,
        role: 'user',
        createdAt: DateTime.now(),
      ),
    ];

    final response = await _repository.sendMessage(userId, message);
    state = response;
    loading = false;
  }
}
