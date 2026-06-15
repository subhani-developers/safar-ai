import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/app_pages.dart';
import '../../../../core/theme/app_colors.dart';

class HomeController extends GetxController {
  final quickActions = const [
    QuickAction('AI Translate', Icons.translate, AppRoutes.translator),
    //QuickAction('Emergency', Icons.emergency, AppRoutes.emergency),
    QuickAction('Emergency SOS', Icons.emergency, AppRoutes.emergencyBeacon),
    //QuickAction('Country Guide', Icons.public, AppRoutes.countryGuide),
    QuickAction('Cultural Check', Icons.public, AppRoutes.culturalCheck),
    QuickAction('Negotiation', Icons.sell, AppRoutes.negotiation),
    QuickAction('Travel Phrases', Icons.record_voice_over, AppRoutes.phrases),
    //QuickAction('Pronunciation', Icons.graphic_eq, AppRoutes.pronunciation),
    QuickAction('Scam Alert', Icons.shield, AppRoutes.scamAlert),
  ];


  final travelTips = const [
    'Keep embassy contacts saved offline before you fly.',
    'Ask taxi drivers for the fare estimate before entering.',
    'Learn one greeting and one apology for every country.',
  ];

  final countries = const ['Saudi Arabia', 'Japan', 'France', 'Turkey'];
}

class QuickAction {
  const QuickAction(this.title, this.icon, this.route);

  final String title;
  final IconData icon;
  final String route;

  Color get color =>
      title == 'Emergency' ? AppColors.danger : AppColors.primary;
}
