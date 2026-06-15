import 'package:get/get.dart';

import '../../core/network/api_client.dart';
import '../../core/services/ai_service.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/connectivity_service.dart';
import '../../core/services/mood_detector_service.dart';
import '../../core/services/storage_service.dart';
import '../../core/services/theme_service.dart';
import '../../core/services/translation_service.dart';
import '../../core/services/voice_service.dart';
import '../../core/services/location_service.dart';
import '../../core/services/memory_service.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';
import '../../features/dashboard/presentation/controllers/home_controller.dart';
import '../../features/emergency/presentation/controllers/emergency_controller.dart';
import '../../features/onboarding/presentation/controllers/onboarding_controller.dart';
import '../../features/translator/presentation/controllers/translator_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Core Services (put permanent first)
    Get.put(StorageService(), permanent: true);
    Get.put(ConnectivityService(), permanent: true);
    Get.put(ApiClient(), permanent: true);
    Get.put(AuthService(), permanent: true);
    Get.put(TranslationService(), permanent: true);
    Get.put(ThemeService(Get.find<StorageService>()), permanent: true);
    Get.put(AiService(), permanent: true);
    Get.put(MemoryService(), permanent: true);  // Add MemoryService
    Get.put(VoiceService(), permanent: true);
    Get.put(LocationService(), permanent: true);
    Get.put(MoodDetector(), permanent: true);

    // Initialize async services after they're registered
    _initServices();

    // Repositories & Controllers
    Get.put<AuthRepository>(
      AuthRepositoryImpl(Get.find<AuthService>()),
      permanent: true,
    );

    Get.put(AuthController(Get.find<AuthRepository>()), permanent: true);
    Get.lazyPut(OnboardingController.new, fenix: true);
    Get.lazyPut(HomeController.new, fenix: true);
    Get.lazyPut(
          () => TranslatorController(
        Get.find<TranslationService>(),
        Get.find<AiService>(),
      ),
      fenix: true,
    );
    Get.lazyPut(() => EmergencyController(Get.find<AiService>()), fenix: true);
  }

  void _initServices() async {
    // Initialize voice service
    await Get.find<VoiceService>().init();

    // Initialize location service (don't await to avoid blocking)
    Get.find<LocationService>().getCurrentLocation();

    // Initialize mood detector with a default controller
    final moodDetector = Get.find<MoodDetector>();
    // Mood detector will be initialized when needed

  }
}