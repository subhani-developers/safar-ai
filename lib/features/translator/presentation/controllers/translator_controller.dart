import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/services/voice_service.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/ai_service.dart';
import '../../../../core/services/translation_service.dart';

class TranslatorController extends GetxController {
  TranslatorController(this._translationService, this._aiService);

  final TranslationService _translationService;
  final AiService _aiService;
  final inputController = TextEditingController();
  final RxString fromLanguage = AppConstants.supportedLanguages.first.obs;
  final RxString toLanguage = 'Arabic'.obs;
  final RxString translatedText = ''.obs;
  final RxBool isLoading = false.obs;
  final RxList<String> history = <String>[].obs;

  final VoiceService _voiceService = Get.find<VoiceService>();


  Future<void> translate() async {
    isLoading.value = true;
    try {
      translatedText.value = await _translationService.translate(
        text: inputController.text,
        from: fromLanguage.value,
        to: toLanguage.value,
      );
      history.insert(0, translatedText.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> playAudio() {
    return _translationService.speak(translatedText.value, toLanguage.value);
  }


  Future<void> askAiForContext() async {
    translatedText.value = await _aiService.travelSupport(inputController.text);
  }

  Future<void> voiceTranslate() async {
    await _voiceService.startListening();

    // Wait for voice input
    await Future.delayed(const Duration(seconds: 3));
    await _voiceService.stopListening();

    inputController.text = _voiceService.recognizedText.value;
    if (inputController.text.isNotEmpty) {
      await translate();
    }
  }
}
