class ChatResponse {
  final String content;
  final String model;
  final int promptTokens;
  final int completionTokens;
  final int totalTokens;

  ChatResponse({
    required this.content,
    required this.model,
    required this.promptTokens,
    required this.completionTokens,
  }) : totalTokens = promptTokens + completionTokens;

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      content: json['choices'][0]['message']['content'] ?? '',
      model: json['model'] ?? '',
      promptTokens: json['usage']?['prompt_tokens'] ?? 0,
      completionTokens: json['usage']?['completion_tokens'] ?? 0,
    );
  }
}