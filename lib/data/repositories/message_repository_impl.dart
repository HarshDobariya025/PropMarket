import '../../domain/entities/message.dart';
import '../../domain/repositories/message_repository.dart';
import '../datasources/local_storage_service.dart';
import '../models/message_model.dart';

class MessageRepositoryImpl implements MessageRepository {
  final LocalStorageService _storage;

  MessageRepositoryImpl(this._storage);

  @override
  Future<List<Message>> getUserMessages(String userId) async {
    final messagesData = await _storage.getMessages();
    return messagesData
        .map((json) => MessageModel.fromJson(json))
        .where((msg) => msg.userId == userId)
        .toList();
  }

  @override
  Future<Message> sendMessage(
      String userId, String propertyId, String content) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final message = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      propertyId: propertyId,
      content: content,
      createdAt: DateTime.now(),
    );

    final messages = await _storage.getMessages();
    messages.add(message.toJson());
    await _storage.saveMessages(messages);

    return message;
  }

  @override
  Future<Message> updateMessage(String messageId, String newContent) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final messages = await _storage.getMessages();
    final index = messages.indexWhere((m) => m['id'] == messageId);

    if (index == -1) {
      throw Exception('Message not found');
    }

    messages[index]['content'] = newContent;
    messages[index]['updatedAt'] = DateTime.now().toIso8601String();
    await _storage.saveMessages(messages);

    return MessageModel.fromJson(messages[index]);
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final messages = await _storage.getMessages();
    messages.removeWhere((m) => m['id'] == messageId);
    await _storage.saveMessages(messages);
  }
}
