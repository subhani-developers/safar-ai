import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/services/ai_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';

class TravelChatScreen extends StatelessWidget {
  const TravelChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final aiService = Get.find<AiService>();
    final inputController = TextEditingController();
    final isTyping = false.obs;
    final messages = <_ChatMessage>[
      const _ChatMessage(
        text:
            'Ask me for emergency help, country-specific etiquette, translation wording, or travel communication support.',
        isUser: false,
      ),
    ].obs;

    Future<void> send() async {
      final text = inputController.text.trim();
      if (text.isEmpty) return;
      messages.add(_ChatMessage(text: text, isUser: true));
      inputController.clear();
      isTyping.value = true;
      final response = await aiService.travelSupport(text);
      isTyping.value = false;
      messages.add(_ChatMessage(text: response, isUser: false));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('AI Travel Chat')),
      body: SafeArea(
        child: AppBackground(
          child: Column(
            children: [
              Expanded(
                child: Obx(
                  () => ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      ...messages.map((message) => _Bubble(message)),
                      if (isTyping.value)
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: GlassCard(
                            margin: EdgeInsets.only(bottom: 12),
                            child: Text('Safar AI is typing...'),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton.filledTonal(
                      onPressed: () {
                        inputController.text = 'How do I politely ask for help?';
                      },
                      icon: const Icon(Icons.mic),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: inputController,
                        decoration: const InputDecoration(
                          hintText: 'Ask Safar AI...',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filled(
                      onPressed: send,
                      icon: const Icon(Icons.send),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({required this.text, required this.isUser});

  final String text;
  final bool isUser;
}

class _Bubble extends StatelessWidget {
  const _Bubble(this.message);

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: GlassCard(
          margin: const EdgeInsets.only(bottom: 12),
          gradient: message.isUser
              ? const LinearGradient(
                  colors: [AppColors.primary, AppColors.accent],
                )
              : null,
          child: Text(
            message.text,
            style: TextStyle(color: message.isUser ? Colors.white : null),
          ),
        ),
      ),
    );
  }
}
