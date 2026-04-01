import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String id;
  final String userId;
  final String propertyId;
  final String content;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Message({
    required this.id,
    required this.userId,
    required this.propertyId,
    required this.content,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        propertyId,
        content,
        createdAt,
        updatedAt,
      ];
}
