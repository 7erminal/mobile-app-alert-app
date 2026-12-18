class ChatResponseModel {
  final String? content;
  final String? sessionId;
  final String? model;
  final String? intent;
  final int? messageCount;
  final bool done;

  const ChatResponseModel({
    this.content,
    this.sessionId,
    this.model,
    this.intent,
    this.messageCount,
    this.done = false,
  });

  factory ChatResponseModel.fromJson(Map<String, dynamic> json) {
    final dynamic result = json['Result'] is Map ? json['Result'] : json;

    final Map<String, dynamic> aiResponseMap = _asMap(result['ai_response']);
    final Map<String, dynamic> metadataMap = _asMap(result['metadata']);
    final Map<String, dynamic> messageMap = _asMap(aiResponseMap['message']);

    return ChatResponseModel(
      content: messageMap['content']?.toString(),
      sessionId: _nestedString(metadataMap, 'session_info', 'session_id'),
      model: aiResponseMap['model']?.toString(),
      intent: _nestedString(metadataMap, 'query_analysis', 'intent'),
      messageCount:
          int.tryParse(_nestedString(metadataMap, 'session_info', 'message_count') ?? ""),
      done: aiResponseMap['done'] == true,
    );
  }

  static Map<String, dynamic> _asMap(dynamic value) {
    return value is Map
        ? Map<String, dynamic>.from(value)
        : <String, dynamic>{};
  }

  // Reads a nested field from a value that may be a real JSON object or a
  // Python dict repr string, e.g. "{'session_id': 'abc-123', ...}".
  static String? _nestedString(
    Map<String, dynamic> container,
    String outerKey,
    String innerKey,
  ) {
    final dynamic raw = container[outerKey];
    if (raw is Map) {
      return raw[innerKey]?.toString();
    }
    if (raw is String) {
      final RegExp re = RegExp(
        """['"]$innerKey['"]\\s*:\\s*['"]?([^,'"\\}]+)['"]?""",
      );
      final Match? match = re.firstMatch(raw);
      return match?.group(1)?.trim();
    }
    return null;
  }
}
