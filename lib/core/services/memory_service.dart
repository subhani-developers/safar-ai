

import 'package:get_storage/get_storage.dart';

class MemoryService {
  final GetStorage _box = GetStorage();
  
  // Store user context
  void rememberUserContext({
    String? currentCountry,
    List<String>? interests,
    String? travelPurpose,
  }) {
    if (currentCountry != null) {
      _box.write('current_country', currentCountry);
      print('📝 Saved country: $currentCountry');
    }
    if (interests != null) {
      _box.write('interests', interests);
      print('📝 Saved interests: $interests');
    }
    if (travelPurpose != null) {
      _box.write('travel_purpose', travelPurpose);
      print('📝 Saved purpose: $travelPurpose');
    }
  }
  
  // Retrieve stored values
  String? get currentCountry {
    final country = _box.read<String>('current_country');
    print('🔍 Reading country: $country');
    return country;
  }
  
  List<String>? get interests => _box.read<List<String>>('interests');
  String? get travelPurpose => _box.read<String>('travel_purpose');
  
  // Get contextual prompt for AI
  String getContextPrompt() {
    final country = currentCountry;
    final purpose = travelPurpose;
    
    if (country != null && purpose != null) {
      return "User is traveling to $country for $purpose. Provide culturally relevant, practical advice.";
    }
    if (country != null) {
      return "User is traveling to $country. Provide culturally appropriate guidance.";
    }
    return "";
  }
  
  // Save medical info for emergency
  void saveMedicalInfo(String info) {
    _box.write('medical_info', info);
  }
  
  String? get medicalInfo => _box.read<String>('medical_info');
  
  // Clear all data
  void clear() {
    _box.remove('current_country');
    _box.remove('interests');
    _box.remove('travel_purpose');
    _box.remove('medical_info');
  }
  
  // Check if user has context
  bool get hasContext => currentCountry != null;
}