import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_event.dart';
import 'chat_state.dart';
import '../message_model.dart';
import '../socket_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final String taskId;
  final SocketService socketService = SocketService();
  List<Message> messages = [];
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

  ChatBloc({required this.taskId}) : super(ChatLoading()) {
    on<ChatConnect>(_onConnect);
    on<ChatSendMessage>(_onSendMessage);
    on<ChatMessageReceived>(_onMessageReceived);
  }

  void _onConnect(ChatConnect event, Emitter<ChatState> emit) {
    socketService.connect(currentUserId);
    socketService.joinRoom(taskId);

    socketService.onPreviousMessages((prevMessages) {
      messages = prevMessages;
      emit(ChatLoaded(messages: messages));
    }, currentUserId);

    socketService.onMessage((message) {
      add(ChatMessageReceived(message));
    }, currentUserId);
  }

  void _onSendMessage(ChatSendMessage event, Emitter<ChatState> emit) {
    final message = Message(
      senderId: currentUserId,
      senderName: 'Me',
      content: event.content,
      isMe: true,
    );

    socketService.sendMessage(taskId, message);
    messages.insert(0, message);
    emit(ChatLoaded(messages: messages, isSending: false));
  }

  void _onMessageReceived(ChatMessageReceived event, Emitter<ChatState> emit) {
    messages.insert(0, event.message);
    emit(ChatLoaded(messages: messages));
  }

  @override
  Future<void> close() {
    socketService.disconnect();
    return super.close();
  }
}
