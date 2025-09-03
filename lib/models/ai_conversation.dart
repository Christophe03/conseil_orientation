import 'ai_message.dart';

class AIConversation {
  final String id;
  final List<AIMessage> messages;
  final DateTime createdAt;
  final DateTime lastUpdated;
  final Map<String, dynamic> context;

  AIConversation({
    required this.id,
    required this.messages,
    required this.createdAt,
    required this.lastUpdated,
    this.context = const {},
  });

  factory AIConversation.create() {
    final now = DateTime.now();
    return AIConversation(
      id: now.millisecondsSinceEpoch.toString(),
      messages: [],
      createdAt: now,
      lastUpdated: now,
    );
  }

  AIConversation addMessage(AIMessage message) {
    return AIConversation(
      id: id,
      messages: [...messages, message],
      createdAt: createdAt,
      lastUpdated: DateTime.now(),
      context: context,
    );
  }

  AIConversation updateContext(Map<String, dynamic> newContext) {
    return AIConversation(
      id: id,
      messages: messages,
      createdAt: createdAt,
      lastUpdated: DateTime.now(),
      context: {...context, ...newContext},
    );
  }

  bool get isEmpty => messages.isEmpty;
  bool get hasMessages => messages.isNotEmpty;
  int get messageCount => messages.length;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'messages': messages.map((msg) => msg.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'lastUpdated': lastUpdated.toIso8601String(),
      'context': context,
    };
  }

  factory AIConversation.fromJson(Map<String, dynamic> json) {
    return AIConversation(
      id: json['id'],
      messages: (json['messages'] as List)
          .map((msg) => AIMessage.fromJson(msg))
          .toList(),
      createdAt: DateTime.parse(json['createdAt']),
      lastUpdated: DateTime.parse(json['lastUpdated']),
      context: json['context'] ?? {},
    );
  }
}

