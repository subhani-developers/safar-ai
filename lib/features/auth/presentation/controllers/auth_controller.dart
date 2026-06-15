import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/app_pages.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthController extends GetxController {
  AuthController(this._repository);

  final AuthRepository _repository;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final RxBool rememberLogin = true.obs;
  final RxBool isLoading = false.obs;

  Future<void> login() => _runAuthAction(() async {
    await _repository.login(emailController.text, passwordController.text);
    Get.offAllNamed(AppRoutes.home);
  });

  Future<void> signup() => _runAuthAction(() async {
    await _repository.signup(emailController.text, passwordController.text);
    Get.offAllNamed(AppRoutes.home);
  });

  Future<void> googleLogin() => _runAuthAction(() async {
    await _repository.googleLogin();
    Get.offAllNamed(AppRoutes.home);
  });

  Future<void> logout() async {
    await _repository.logout();
    Get.offAllNamed(AppRoutes.login);
  }

  Future<void> _runAuthAction(Future<void> Function() action) async {
    if (!_isValidEmail(emailController.text) &&
        emailController.text.trim().isNotEmpty) {
      Get.snackbar('Check email', 'Enter a valid email address.');
      return;
    }
    isLoading.value = true;
    try {
      await action();
    } catch (error) {
      Get.snackbar('Authentication failed', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  bool _isValidEmail(String value) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim());
  }
}
