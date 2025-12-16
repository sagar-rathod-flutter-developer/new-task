import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'message_model.dart';

class SocketService {
  late IO.Socket socket;

  void connect(String userId) {
    socket = IO.io(
      'http://10.0.2.2:3000', // use your server IP
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setQuery({'userId': userId})
          .build(),
    );

    socket.connect();
  }

  void joinRoom(String taskId) {
    socket.emit('join_task', taskId); // match server event name
  }

  void sendMessage(String taskId, Message message) {
    socket.emit('send_message', {
      'taskId': taskId,
      ...message.toJson(),
    });
  }

  void onMessage(Function(Message) callback, String currentUserId) {
    socket.on('receive_message', (data) {
      callback(Message.fromJson(Map<String, dynamic>.from(data), currentUserId: currentUserId));
    });
  }

  void onPreviousMessages(Function(List<Message>) callback, String currentUserId) {
    socket.on('previous_messages', (data) {
      final list = (data as List)
          .map((m) => Message.fromJson(Map<String, dynamic>.from(m), currentUserId: currentUserId))
          .toList();
      callback(list);
    });
  }

  void disconnect() {
    socket.disconnect();
  }
}
