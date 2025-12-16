import '../message_model.dart';

abstract class ChatEvent {}

class ChatConnect extends ChatEvent {
  final String taskId;
  ChatConnect(this.taskId);
}

class ChatSendMessage extends ChatEvent {
  final String content;
  ChatSendMessage(this.content);
}

class ChatMessageReceived extends ChatEvent {
  final Message message;
  ChatMessageReceived(this.message);
}
