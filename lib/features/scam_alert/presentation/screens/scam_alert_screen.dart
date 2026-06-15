import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/services/ai_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';

class ScamAlertScreen extends StatelessWidget {
  const ScamAlertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final messageController = TextEditingController();
    final messages = <String>[
      'AI: Describe the situation and I will flag warning signs, response options, and useful phrases.',
    ].obs;

    void send() async {
      final text = messageController.text.trim();
      if (text.isEmpty) return;
      messages.add('You: $text');
      messageController.clear();

      // Get AI response
      final aiService = Get.find<AiService>();
      final response = await aiService.detectScam(text);
      messages.add('AI: $response');
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Scam Alert Assistant')),
      body: AppBackground(
        child: Column(
          children: [
            Expanded(
              child: Obx(
                () => ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final isUser = messages[index].startsWith('You:');
                    return Align(
                      alignment: isUser
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 310),
                        child: GlassCard(
                          margin: const EdgeInsets.only(bottom: 12),
                          gradient: isUser
                              ? const LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.secondary,
                                  ],
                                )
                              : null,
                          child: Text(
                            messages[index],
                            style: TextStyle(
                              color: isUser ? Colors.white : null,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: const InputDecoration(
                        hintText: 'Taxi driver asking extra money...',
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
    );
  }
}
