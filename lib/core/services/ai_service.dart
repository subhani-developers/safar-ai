import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter/foundation.dart';
import 'api_key_service.dart';

class AiService {
  late final GenerativeModel _model;
  late final GenerativeModel _chatModel;

  AiService() {
    print('🤖 Initializing AiService...');
    print('🔑 API Key present: ${ApiKeyService.geminiApiKey.isNotEmpty}');

    //  MODEL NAMES
    /*const String modelName = 'gemini-pro';
    const String chatModelName = 'gemini-pro';*/

    const String modelName = 'gemini-2.5-flash';
    const String chatModelName = 'gemini-2.5-flash';

    _model = GenerativeModel(
      model: modelName,
      apiKey: ApiKeyService.geminiApiKey,
      generationConfig: GenerationConfig(
        temperature: 0.7,

      ),
    );

    _chatModel = GenerativeModel(
      model: chatModelName,
      apiKey: ApiKeyService.geminiApiKey,
      generationConfig: GenerationConfig(
        temperature: 0.9,

      ),
    );

    print('✅ AiService initialized with model: $modelName');
  }

  // TEST METHOD - Verify API works
  Future<String> testApiConnection() async {
    print('🧪 Testing API connection...');
    try {
      final response = await _model.generateContent([
        Content.text('Say "API is working" in exactly 3 words.')
      ]);
      print('✅ API Test SUCCESS: ${response.text}');
      return response.text ?? 'API test failed';
    } catch (e) {
      print('❌ API Test FAILED: $e');
      return 'API Error: $e';
    }
  }

  Future<String> travelSupport(String prompt) async {
    print('📤 Sending to Gemini: $prompt');

    try {
      final chat = _chatModel.startChat();
      final response = await chat.sendMessage(Content.text(prompt));

      print('📥 Gemini Response: ${response.text}');
      return response.text?.trim() ?? 'No response from AI';
    } catch (e) {
      print('❌ Gemini Error: $e');
      return _getFallbackResponse(prompt);
    }
  }

  Future<List<String>> emergencyActions(String category) async {
    print('🚨 Getting emergency actions for: $category');

    final prompt = '''
      You are a travel safety assistant. For emergency category "$category", 
      provide exactly 4 short, actionable steps a traveler should take.
      Return only as a numbered list, each step under 10 words.
      Example:
      1. Move to safe public place
      2. Contact local emergency services
      3. Keep documents handy
      4. Notify your embassy
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text ?? '';

      print('📥 Emergency response: $text');

      final actions = <String>[];
      final lines = text.split('\n');
      for (var line in lines) {
        final match = RegExp(r'^\d+\.\s*(.+)$').firstMatch(line);
        if (match != null && actions.length < 4) {
          actions.add(match.group(1)!);
        }
      }

      return actions.isEmpty ? _getDefaultEmergencyActions(category) : actions;
    } catch (e) {
      print('❌ Emergency actions error: $e');
      return _getDefaultEmergencyActions(category);
    }
  }

  Future<Map<String, dynamic>> checkCulturalSensitivity(String text, String country) async {
    print('🌍 Checking cultural sensitivity: "$text" in $country');

    final prompt = '''
      Analyze this text for cultural appropriateness in $country: "$text"
      
      Return ONLY valid JSON with no extra text:
      {
        "isAppropriate": true or false,
        "riskLevel": "low" or "medium" or "high",
        "suggestion": "better alternative phrase",
        "why": "brief cultural explanation"
      }
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final jsonStr = response.text?.trim() ?? '{}';
      final cleaned = jsonStr.replaceAll('```json', '').replaceAll('```', '');

      print('📥 Cultural response: $cleaned');

      final isAppropriate = cleaned.contains('"isAppropriate": true');
      final riskLevel = cleaned.contains('"riskLevel": "high"') ? 'high'
          : cleaned.contains('"riskLevel": "medium"') ? 'medium' : 'low';

      String suggestion = '';
      String why = '';

      final suggestionMatch = RegExp(r'"suggestion":\s*"([^"]+)"').firstMatch(cleaned);
      if (suggestionMatch != null) suggestion = suggestionMatch.group(1)!;

      final whyMatch = RegExp(r'"why":\s*"([^"]+)"').firstMatch(cleaned);
      if (whyMatch != null) why = whyMatch.group(1)!;

      return {
        'isAppropriate': isAppropriate,
        'riskLevel': riskLevel,
        'suggestion': suggestion,
        'why': why,
      };
    } catch (e) {
      print('❌ Cultural check error: $e');
      return {
        'isAppropriate': true,
        'riskLevel': 'low',
        'suggestion': '',
        'why': 'Unable to analyze at this moment.',
      };
    }
  }

  Future<String> generateEmergencyMessage({
    required String location,
    required String medicalInfo,
    required String country,
  }) async {
    print('🚨 Generating emergency message for: $country');
    print('📍 Location: $location');
    print('💊 Medical: $medicalInfo');

    final prompt = '''
      Generate a URGENT help message in English and the local language of $country.
      
      Include these elements:
      - "EMERGENCY SOS - I need immediate help"
      - Location: $location
      - Medical info: $medicalInfo
      - Request for emergency services
      
      Format as:
      [ENGLISH VERSION]
      [LOCAL LANGUAGE VERSION]
      
      Keep under 150 words total. Make it clear and urgent.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      print('📥 Emergency message generated successfully');
      return response.text ?? "EMERGENCY: I need help at $location";
    } catch (e) {
      print('❌ Emergency message error: $e');
      return "🚨 EMERGENCY SOS\nI need immediate help at $location\n$medicalInfo\nPlease contact emergency services.";
    }
  }

  Future<String> negotiationStrategy({
    required String item,
    required String askedPrice,
    required String targetPrice,
    required String country,
  }) async {
    print('💰 Getting negotiation strategy for: $item in $country');

    final prompt = '''
      You are a negotiation coach for travelers in $country.
      
      Item: $item
      Asked price: $askedPrice
      Target price: $targetPrice
      
      Provide a short negotiation strategy including:
      1. Opening counter-offer amount
      2. Key phrase in local language with pronunciation
      3. Body language tip
      4. Final walk-away price
      
      Keep response under 150 words, friendly and practical.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? "Start with 40% of asking price. Be friendly but firm.";
    } catch (e) {
      print('❌ Negotiation error: $e');
      return "Start with 40% of asking price. Be friendly but firm. Know your walk-away price.";
    }
  }

  Future<String> summarizeDocument(String extractedText) async {
    final prompt = '''
      Summarize this travel document/receipt information:
      "$extractedText"
      
      Extract and organize:
      - Total amount (if receipt)
      - Important dates (if ticket)
      - Key contact info (if document)
      - Critical warnings or notes
      
      Keep under 100 words. Use bullet points.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? "Document processed. Key info extracted.";
    } catch (e) {
      print('❌ Document summary error: $e');
      return "Document scanned. Please review the original for details.";
    }
  }

  Future<String> getCalmingTip() async {
    final prompt = '''
      Provide ONE short, calming travel tip for a stressed traveler.
      Keep under 30 words. Be empathetic and practical.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? "Take a deep breath. You've got this, traveler.";
    } catch (e) {
      print('❌ Calming tip error: $e');
      return "Pause for a moment. You are capable and prepared.";
    }
  }

  Future<String> detectScam(String situation) async {
    final prompt = '''
      Analyze this travel situation for potential scam: "$situation"
      
      Respond with:
      🚨 WARNING SIGNS: (list 2-3 red flags)
      ✅ WHAT TO DO: (2-3 action steps)
      💬 USEFUL PHRASE: (1 polite refusal phrase)
      
      Keep response under 150 words, actionable and clear.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? 'If something feels wrong, pause and verify with official sources.';
    } catch (e) {
      print('❌ Scam detection error: $e');
      return '⚠️ Warning: Trust your instincts. Verify everything with official sources.';
    }
  }

  Future<String> analyzePronunciation(String spokenText, String targetText) async {
    final prompt = '''
      Compare what user said: "$spokenText" vs expected: "$targetText"
      Give 2 specific pronunciation tips and a confidence score (0-100%).
      Keep response very short, under 80 words.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? 'Practice tip: Break words into syllables and speak slowly.';
    } catch (e) {
      print('❌ Pronunciation error: $e');
      return '🎤 Practice tip: Listen and repeat slowly. Focus on vowel sounds.';
    }
  }

  String _getFallbackResponse(String prompt) {
    if (prompt.toLowerCase().contains('emergency')) {
      return '🚨 Contact local emergency services immediately. Find a safe location and call for help.';
    }
    if (prompt.toLowerCase().contains('restaurant') || prompt.toLowerCase().contains('food')) {
      return '🍽️ Learn basic phrases: "vegetarian", "allergy", "bill please". Point to menu items.';
    }
    return '🌍 Stay calm and observe local customs. When unsure, ask "How can I do this properly?"';
  }

  List<String> _getDefaultEmergencyActions(String category) {
    return [
      '🚨 Move to a safe public place immediately',
      '📞 Contact local emergency services or your embassy',
      '📄 Keep all documents and receipts saved',
      '💬 Ask for official help with clear simple words',
    ];
  }
}