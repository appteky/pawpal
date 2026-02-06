import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../views/main_layout.dart';
import '../views/auth/login_view.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  void login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      errorMessage.value = 'Please fill in all fields';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      bool success = await _authService.login(
        emailController.text.trim(),
        passwordController.text,
      );

      if (success) {
        Get.offAll(() => const MainLayout());
      } else {
        errorMessage.value =
            'Invalid email or password (try password: "password")';
      }
    } catch (e) {
      errorMessage.value = 'An error occurred';
    } finally {
      isLoading.value = false;
    }
  }

  void register() async {
    if (emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        nameController.text.isEmpty) {
      errorMessage.value = 'Please fill in all fields';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      bool success = await _authService.register(
        nameController.text.trim(),
        emailController.text.trim(),
        passwordController.text,
      );

      if (success) {
        Get.offAll(() => const MainLayout());
      } else {
        errorMessage.value = 'Registration failed';
      }
    } catch (e) {
      errorMessage.value = 'An error occurred';
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    _authService.logout();
    Get.offAll(() => const LoginView());
  }
}
