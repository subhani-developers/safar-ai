import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/section_title.dart';
import '../controllers/translator_controller.dart';

class TranslatorScreen extends GetView<TranslatorController> {
  const TranslatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Translator')),
      body: AppBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Language Row - More compact
              Row(
                children: [
                  Expanded(
                    child: _LanguagePickerCompact(controller.fromLanguage),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6),
                    child: Icon(Icons.swap_horiz, size: 18),
                  ),
                  Expanded(
                    child: _LanguagePickerCompact(controller.toLanguage),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GlassCard(
                child: Column(
                  children: [
                    TextField(
                      controller: controller.inputController,
                      minLines: 4,
                      maxLines: 6,
                      decoration: const InputDecoration(
                        hintText: 'Type or speak...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(12),
                      ),
                      style: const TextStyle(fontSize: 14),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: controller.voiceTranslate,
                          icon: const Icon(Icons.mic, size: 22),
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: controller.askAiForContext,
                          icon: const Icon(Icons.auto_awesome, size: 16),
                          label: const Text('AI', style: TextStyle(fontSize: 12)),
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                    () => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : GradientButton(
                  label: 'Translate',
                  icon: Icons.translate,
                  onPressed: controller.translate,
                ),
              ),
              const SizedBox(height: 20),
              Obx(
                    () => controller.translatedText.value.isEmpty
                    ? const SizedBox.shrink()
                    : GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.translatedText.value,
                        style: const TextStyle(fontSize: 14, height: 1.4),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          _buildChip(Icons.volume_up, 'Play', controller.playAudio),
                          _buildChip(Icons.copy, 'Copy', () {
                            Get.snackbar('Copied', 'Translation copied',
                              snackPosition: SnackPosition.BOTTOM,
                              duration: const Duration(seconds: 1),
                            );
                          }),
                          _buildChip(Icons.favorite_border, 'Save', () {
                            Get.snackbar('Saved', 'Added to favorites',
                              snackPosition: SnackPosition.BOTTOM,
                              duration: const Duration(seconds: 1),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SectionTitle('Recent'),
              Obx(
                    () => Column(
                  children: controller.history
                      .take(4)
                      .map(
                        (item) => ListTile(
                      dense: true,
                      leading: const Icon(Icons.history, size: 18, color: AppColors.primary),
                      title: Text(item, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13)),
                    ),
                  )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChip(IconData icon, String label, VoidCallback onPressed) {
    return ActionChip(
      avatar: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      onPressed: onPressed,
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}

// Compact Language Picker - No overflow
class _LanguagePickerCompact extends StatelessWidget {
  const _LanguagePickerCompact(this.value);

  final RxString value;

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.muted.withValues(alpha: 0.2)),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value.value,
            isExpanded: true,
            isDense: true,
            items: AppConstants.supportedLanguages.map((language) {
              return DropdownMenuItem(
                value: language,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    _getShortLanguageName(language),
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              );
            }).toList(),
            onChanged: (language) {
              if (language != null) value.value = language;
            },
            icon: const Icon(Icons.arrow_drop_down, size: 20),
            iconSize: 20,
            borderRadius: BorderRadius.circular(12),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          ),
        ),
      ),
    );
  }

  // Optional: Shorten language names for better fit
  String _getShortLanguageName(String language) {
    const shortNames = {
      'English': 'EN',
      'Hindi': 'HI',
      'Urdu': 'UR',
      'Arabic': 'AR',
      'French': 'FR',
      'Japanese': 'JA',
      'Turkish': 'TR',
      'German': 'DE',
    };
    return shortNames[language] ?? language.substring(0, 3);
  }
}