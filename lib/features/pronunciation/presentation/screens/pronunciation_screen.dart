import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/gradient_button.dart';

class PronunciationScreen extends StatelessWidget {
  const PronunciationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final score = 0.84.obs;
    return Scaffold(
      appBar: AppBar(title: const Text('Pronunciation Coach')),
      body: AppBackground(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            GlassCard(
              child: Column(
                children: [
                  Obx(
                    () => Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 160,
                          height: 160,
                          child: CircularProgressIndicator(
                            value: score.value,
                            strokeWidth: 14,
                            backgroundColor: AppColors.primary.withValues(
                              alpha: 0.12,
                            ),
                          ),
                        ),
                        Text(
                          '${(score.value * 100).round()}',
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      hintText:
                          'Practice sentence: Where is the nearest hospital?',
                    ),
                  ),
                  const SizedBox(height: 16),
                  GradientButton(
                    label: 'Analyze Pronunciation',
                    icon: Icons.mic,
                    onPressed: () {
                      score.value = 0.91;
                      Get.snackbar(
                        'Analysis complete',
                        'Focus on the ending consonants.',
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Improvement Suggestions',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 10),
                  Text('Slow down on multi-syllable words.'),
                  Text('Raise pitch slightly for polite questions.'),
                  Text('Repeat: nearest hospital, nearest hospital.'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
