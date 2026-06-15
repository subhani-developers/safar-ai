import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  final RxInt index = 0.obs;

  void next() {
    if (index.value == 2) {
      Get.offAllNamed('/login');
      return;
    }
    pageController.nextPage(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  void skip() => Get.offAllNamed('/login');

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
