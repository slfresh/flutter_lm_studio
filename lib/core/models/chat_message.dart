import 'package:equatable/equatable.dart';

class ChatMessage extends Equatable {
  final String id;
  final String role;
  final String content;
  final DateTime timestamp;

  ChatMessage({
    String? id,
    required this.role,
    required this.content,
    DateTime? timestamp,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'role': role,
    'content': content,
  };

  factory ChatMessage.user(String content) => ChatMessage(
    role: 'user',
    content: content,
  );

  factory ChatMessage.assistant(String content) => ChatMessage(
    role: 'assistant',
    content: content,
  );

  factory ChatMessage.system(String content) => ChatMessage(
    role: 'system',
    content: content,
  );

  @override
  List<Object?> get props => [id, role, content, timestamp];
}