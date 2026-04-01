import 'package:equatable/equatable.dart';

abstract class MessageEvent extends Equatable {
  const MessageEvent();

  @override
  List<Object?> get props => [];
}

class LoadMessages extends MessageEvent {
  final String userId;

  const LoadMessages(this.userId);

  @override
  List<Object?> get props => [userId];
}

class SendMessage extends MessageEvent {
  final String userId;
  final String propertyId;
  final String content;

  const SendMessage({
    required this.userId,
    required this.propertyId,
    required this.content,
  });

  @override
  List<Object?> get props => [userId, propertyId, content];
}

class UpdateMessage extends MessageEvent {
  final String messageId;
  final String newContent;

  const UpdateMessage({
    required this.messageId,
    required this.newContent,
  });

  @override
  List<Object?> get props => [messageId, newContent];
}

class DeleteMessage extends MessageEvent {
  final String messageId;

  const DeleteMessage(this.messageId);

  @override
  List<Object?> get props => [messageId];
}
