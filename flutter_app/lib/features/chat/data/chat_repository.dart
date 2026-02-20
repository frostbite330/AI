import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../services/api_client.dart';
import '../domain/chat_message.dart';

class ChatRepository {
  ChatRepository(this._apiClient, this._cache);

  final ApiClient _apiClient;
  final Box _cache;

  Future<List<ChatMessage>> sendMessage(String userId, String input) async {
    final response = await _apiClient.post('/chat', data: {
      'userId': userId,
      'message': input,
    });

    final messages = (response.data['messages'] as List)
        .map((item) => ChatMessage.fromJson(Map<String, dynamic>.from(item)))
        .toList();

    await _cache.put('chat_$userId', jsonEncode(messages.map((e) => e.toJson()).toList()));
    return messages;
  }

  List<ChatMessage> loadOfflineChat(String userId) {
    final raw = _cache.get('chat_$userId');
    if (raw == null) return [];

    final decoded = (jsonDecode(raw as String) as List)
        .map((item) => ChatMessage.fromJson(Map<String, dynamic>.from(item)))
        .toList();

    return decoded;
  }
}
