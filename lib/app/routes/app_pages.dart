import 'package:get/get.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/country_guide/presentation/screens/country_guide_screen.dart';
import '../../features/cultural_check/cultural_check_screen.dart';
import '../../features/dashboard/presentation/screens/home_screen.dart';
import '../../features/emergency/presentation/screens/emergency_beacon.dart';
import '../../features/emergency/presentation/screens/emergency_screen.dart';
import '../../features/negotiation/negotiation_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/phrases/presentation/screens/travel_phrases_screen.dart';
import '../../features/pronunciation/presentation/screens/pronunciation_screen.dart';
import '../../features/scam_alert/presentation/screens/scam_alert_screen.dart';
import '../../features/settings/presentation/screens/profile_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/travel_chat/presentation/screens/travel_chat_screen.dart';
import '../../features/translator/presentation/screens/translator_screen.dart';

class AppRoutes {
  const AppRoutes._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const translator = '/translator';
  static const emergency = '/emergency';
  static const emergencyBeacon = '/emergency-beacon';
  static const countryGuide = '/country-guide';
  static const culturalCheck = '/cultural-check';
  static const negotiation = '/negotiation';
  static const phrases = '/phrases';
  static const pronunciation = '/pronunciation';
  static const scamAlert = '/scam-alert';
  static const chat = '/chat';
  static const profile = '/profile';
  static const settings = '/settings';
}
class AppPages {
  const AppPages._();

  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.signup, page: () => const SignupScreen()),
    GetPage(name: AppRoutes.home, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.translator, page: () => const TranslatorScreen()),
    GetPage(name: AppRoutes.emergency, page: () => const EmergencyScreen()),
    GetPage(name: AppRoutes.emergencyBeacon, page: () => const EmergencyBeacon()),
    GetPage(name: AppRoutes.culturalCheck, page: () => const CulturalCheckScreen()),
    GetPage(name: AppRoutes.negotiation, page: () => const NegotiationScreen()),
    GetPage(name: AppRoutes.countryGuide, page: () => const CountryGuideScreen()),
    GetPage(name: AppRoutes.phrases, page: () => const TravelPhrasesScreen()),
    GetPage(name: AppRoutes.pronunciation, page: () => const PronunciationScreen()),
    GetPage(name: AppRoutes.scamAlert, page: () => const ScamAlertScreen()),
    GetPage(name: AppRoutes.chat, page: () => const TravelChatScreen()),
    GetPage(name: AppRoutes.profile, page: () => const ProfileScreen()),
    GetPage(name: AppRoutes.settings, page: () => const SettingsScreen()),
  ];
}