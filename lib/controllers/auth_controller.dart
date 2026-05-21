// lib/controllers/auth_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final loggedIn = await AuthService.isLoggedIn();
    if (loggedIn) {
      Get.offAllNamed('/characters');
    }
  }

  Future<void> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Failed!',
        'Username dan password tidak boleh kosong',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      final success = await AuthService.login(username, password);
      if (success) {
        Get.snackbar(
          'Success!',
          'Login Successfully',
          backgroundColor: const Color(0xFF2D6A4F),
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
        await Future.delayed(const Duration(milliseconds: 600));
        Get.offAllNamed('/characters');
      } else {
        Get.snackbar(
          'Failed!',
          'Username atau password salah',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await AuthService.logout();
    Get.offAllNamed('/login');
    Get.snackbar(
      'Success!',
      'Logged out Successfully',
      backgroundColor: const Color(0xFF2D6A4F),
      colorText: Colors.white,
    );
  }
}
