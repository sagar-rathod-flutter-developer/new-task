class Message {
  final String senderId;
  final String senderName;
  final String content;
  final bool isMe;

  Message({
    required this.senderId,
    required this.senderName,
    required this.content,
    required this.isMe,
  });

  // Convert Message to JSON for Socket.IO
  Map<String, dynamic> toJson() {
    return {
      'senderId': senderId,
      'senderName': senderName,
      'content': content,
    };
  }

  // Convert JSON from Socket.IO to Message
  factory Message.fromJson(Map<String, dynamic> json, {String? currentUserId}) {
    return Message(
      senderId: json['senderId'],
      senderName: json['senderName'],
      content: json['content'],
      isMe: currentUserId != null ? json['senderId'] == currentUserId : false,
    );
  }
}
