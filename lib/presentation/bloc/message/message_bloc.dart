import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/message_repository.dart';
import 'message_event.dart';
import 'message_state.dart';

class MessageBloc extends Bloc<MessageEvent, MessageState> {
  final MessageRepository _messageRepository;

  MessageBloc(this._messageRepository) : super(MessageInitial()) {
    on<LoadMessages>(_onLoadMessages);
    on<SendMessage>(_onSendMessage);
    on<UpdateMessage>(_onUpdateMessage);
    on<DeleteMessage>(_onDeleteMessage);
  }

  Future<void> _onLoadMessages(
    LoadMessages event,
    Emitter<MessageState> emit,
  ) async {
    try {
      emit(MessageLoading());
      final messages = await _messageRepository.getUserMessages(event.userId);
      
      if (messages.isEmpty) {
        emit(MessageEmpty());
      } else {
        emit(MessageLoaded(messages));
      }
    } catch (e) {
      emit(MessageError(e.toString()));
    }
  }

  Future<void> _onSendMessage(
    SendMessage event,
    Emitter<MessageState> emit,
  ) async {
    try {
      await _messageRepository.sendMessage(
        event.userId,
        event.propertyId,
        event.content,
      );
      // Reload messages after sending
      add(LoadMessages(event.userId));
    } catch (e) {
      emit(MessageError(e.toString()));
    }
  }

  Future<void> _onUpdateMessage(
    UpdateMessage event,
    Emitter<MessageState> emit,
  ) async {
    try {
      await _messageRepository.updateMessage(
        event.messageId,
        event.newContent,
      );
      // Reload messages after updating
      if (state is MessageLoaded) {
        final currentState = state as MessageLoaded;
        final userId = currentState.messages.first.userId;
        add(LoadMessages(userId));
      }
    } catch (e) {
      emit(MessageError(e.toString()));
    }
  }

  Future<void> _onDeleteMessage(
    DeleteMessage event,
    Emitter<MessageState> emit,
  ) async {
    try {
      await _messageRepository.deleteMessage(event.messageId);
      // Reload messages after deletion
      if (state is MessageLoaded) {
        final currentState = state as MessageLoaded;
        final userId = currentState.messages.first.userId;
        add(LoadMessages(userId));
      }
    } catch (e) {
      emit(MessageError(e.toString()));
    }
  }
}
