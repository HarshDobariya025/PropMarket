import '../entities/message.dart';

abstract class MessageRepository {
  Future<List<Message>> getUserMessages(String userId);
  Future<Message> sendMessage(String userId, String propertyId, String content);
  Future<Message> updateMessage(String messageId, String newContent);
  Future<void> deleteMessage(String messageId);
}
