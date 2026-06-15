import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'ai_service.dart';
import '../theme/app_colors.dart';

class MoodDetector extends GetxService {
  final Rx<String> mood = 'calm'.obs;
  final Rx<Color> accentColor = AppColors.primary.obs;
  final RxString calmingTip = ''.obs;
  Timer? _resetTimer;

  void trackTyping(TextEditingController controller) {
    var corrections = 0;
    var rapidTypingCount = 0;

    controller.addListener(() {
      // Simple stress detection: rapid typing
      rapidTypingCount++;

      if (rapidTypingCount > 8) {
        if (mood.value != 'stressed') {
          mood.value = 'stressed';
          accentColor.value = AppColors.warning;
          _showCalmingTip();
        }
      } else if (rapidTypingCount == 0 && mood.value == 'stressed') {
        mood.value = 'calm';
        accentColor.value = AppColors.primary;
      }

      // Reset timer
      _resetTimer?.cancel();
      _resetTimer = Timer(const Duration(seconds: 2), () {
        rapidTypingCount = 0;
        if (mood.value == 'stressed') {
          mood.value = 'calm';
          accentColor.value = AppColors.primary;
        }
      });
    });
  }

  Future<void> _showCalmingTip() async {
    final aiService = Get.find<AiService>();
    final tip = await aiService.getCalmingTip();
    calmingTip.value = tip;

    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.snackbar(
      '🧘 Take a Moment',
      tip,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.warning.withValues(alpha: 0.95),
      colorText: Colors.white,
      duration: const Duration(seconds: 4),
      icon: const Icon(Icons.self_improvement, color: Colors.white),
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
    );
  }

  @override
  void onClose() {
    _resetTimer?.cancel();
    super.onClose();
  }
}