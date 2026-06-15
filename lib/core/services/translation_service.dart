import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'api_key_service.dart';

class TranslationService {
  late final GenerativeModel _model;
  final FlutterTts _tts = FlutterTts();

  TranslationService() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: ApiKeyService.geminiApiKey,
    );
  }

  Future<String> translate({
    required String text,
    required String from,
    required String to,
  }) async {
    if (text.trim().isEmpty) return 'Enter text to translate';

    final prompt = '''
      Translate this text from $from to $to.
      Only respond with the translation, nothing else.
      Text to translate: "$text"
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text?.trim() ?? text;
    } catch (e) {
      return '[Translation error] $text';
    }
  }

  Future<void> speak(String text, String language) async {
    try {
      final localeMap = {
        'English': 'en-US',
        'Hindi': 'hi-IN',
        'Urdu': 'ur-PK',
        'Arabic': 'ar-SA',
        'French': 'fr-FR',
        'Japanese': 'ja-JP',
        'Turkish': 'tr-TR',
        'German': 'de-DE',
      };

      await _tts.setLanguage(localeMap[language] ?? 'en-US');
      await _tts.setSpeechRate(0.5);
      await _tts.speak(text);
    } catch (e) {
      await _tts.setLanguage('en-US');
      await _tts.speak(text);
    }
  }

  void stopSpeaking() => _tts.stop();
}