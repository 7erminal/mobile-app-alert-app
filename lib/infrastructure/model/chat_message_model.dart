class ChatMessageModel {
  final String? role;
  final String? content;

  const ChatMessageModel({this.role, this.content});

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      role: json['role']?.toString(),
      content: json['content']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'content': content,
    };
  }

  bool get isUser => role == "user";
}
