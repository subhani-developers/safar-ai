import 'package:get/get.dart';

import '../../../../core/services/ai_service.dart';

class EmergencyController extends GetxController {
  EmergencyController(this._aiService);

  final AiService _aiService;
  final categories = const [
    'Lost Passport',
    'Lost Luggage',
    'Medical Emergency',
    'Police Assistance',
    'Stolen Wallet',
    'Need Help',
  ];
  final RxString selectedCategory = 'Lost Passport'.obs;
  final RxList<String> actions = <String>[].obs;
  final RxBool isLoading = false.obs;

  Future<void> select(String category) async {
    selectedCategory.value = category;
    isLoading.value = true;
    try {
      actions.assignAll(await _aiService.emergencyActions(category));
    } finally {
      isLoading.value = false;
    }
  }

  String phraseFor(String category) {
    return 'I need assistance with $category. Please help me contact the proper authority.';
  }
}
