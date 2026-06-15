import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:get/get.dart';

class VoiceService extends GetxService {
  final SpeechToText _speech = SpeechToText();
  final RxBool isListening = false.obs;
  final RxString recognizedText = ''.obs;
  final RxBool isAvailable = false.obs;

  Future<bool> init() async {
    final available = await _speech.initialize(
      onStatus: (status) => debugPrint('Speech status: $status'),
      onError: (error) => debugPrint('Speech error: $error'),
    );
    isAvailable.value = available;
    return available;
  }

  Future<void> startListening() async {
    if (!_speech.isAvailable) {
      await init();
    }

    recognizedText.value = '';
    isListening.value = true;

    await _speech.listen(
      onResult: (result) {
        recognizedText.value = result.recognizedWords;
      },
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 2),
      partialResults: true,
      localeId: 'en_US',
    );
  }

  Future<void> stopListening() async {
    await _speech.stop();
    isListening.value = false;
  }

  @override
  void onClose() {
    _speech.stop();
    super.onClose();
  }
}