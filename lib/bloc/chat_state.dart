import '../message_model.dart';

abstract class ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<Message> messages;
  final bool isSending;

  ChatLoaded({required this.messages, this.isSending = false});
}

class ChatError extends ChatState {
  final String message;
  ChatError(this.message);
}
