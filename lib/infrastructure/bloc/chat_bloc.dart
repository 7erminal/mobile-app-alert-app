import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:mobileapp_alert_app/index.dart';

class ChatBloc with ChangeNotifier {
  List<ChatMessageModel> messages = [];
  String? sessionId;
  bool isTyping = false;

  void addWelcomeMessage() {
    if (messages.isNotEmpty) return;
    messages = const [
      ChatMessageModel(
        role: "assistant",
        content:
            "Hello! I'm your AI assistant. Ask me about service trends, "
            "failure rates, alerts, or any of your affiliate services.",
      ),
    ];
    notifyListeners();
  }

  Future<String> _getUserId() async {
    await initLocalStorage();
    var stored = localStorage.getItem('chat_user_id')?.toString();
    if (stored == null || stored.isEmpty) {
      stored = "mobile-${DateTime.now().millisecondsSinceEpoch}";
      localStorage.setItem('chat_user_id', stored);
    }
    return stored;
  }

  Future<void> sendMessage(String content) async {
    final String message = content.trim();
    if (message.isEmpty || isTyping) return;

    messages = [
      ...messages,
      ChatMessageModel(role: "user", content: message),
    ];
    isTyping = true;
    notifyListeners();

    final String userId = await _getUserId();
    final List<Map<String, String>> history = messages
        .map((m) => {"role": m.role ?? "user", "content": m.content ?? ""})
        .toList();

    dynamic response = await ApiFetcher.instance.sendChatMessage(
      userId: userId,
      messages: history,
      sessionId: sessionId,
    );

    if (response is Map) {
      final ChatResponseModel chatResponse =
          ChatResponseModel.fromJson(Map<String, dynamic>.from(response));
      final String reply = chatResponse.content ?? "";

      if (chatResponse.sessionId != null && chatResponse.sessionId!.isNotEmpty) {
        sessionId = chatResponse.sessionId;
      }

      messages = [
        ...messages,
        ChatMessageModel(
          role: "assistant",
          content: reply.isNotEmpty
              ? reply
              : "Sorry, I couldn't process that request. Please try again.",
        ),
      ];
    } else {
      messages = [
        ...messages,
        const ChatMessageModel(
          role: "assistant",
          content:
              "Sorry, something went wrong connecting to the assistant. "
              "Please check your connection and try again.",
        ),
      ];
    }

    isTyping = false;
    notifyListeners();
  }

  void clearChat() {
    messages = [];
    sessionId = null;
    isTyping = false;
    addWelcomeMessage();
  }
}
