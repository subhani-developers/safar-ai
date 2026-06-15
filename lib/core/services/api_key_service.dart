
import 'package:flutter/foundation.dart';
import 'package:safarai/core/services/ai_service.dart';

class ApiKeyService {

  static String get geminiApiKey {

    //TODO fetch this key Environment variables.
    const key = 'API KEY';

    return key;
  }
}