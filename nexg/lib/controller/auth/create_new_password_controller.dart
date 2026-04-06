import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateNewPasswordController extends GetxController {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;

  final hasMinLength = false.obs;
  final hasUppercase = false.obs;
  final hasNumber = false.obs;
  final hasSpecialCharacter = false.obs;

  void onBack() {
    Get.back();
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  void onPasswordChanged(String value) {
    hasMinLength.value = value.length >= 8;
    hasUppercase.value = RegExp(r'[A-Z]').hasMatch(value);
    hasNumber.value = RegExp(r'[0-9]').hasMatch(value);
    hasSpecialCharacter.value = RegExp(
      r'[!@#$%^&*(),.?":{}|<>_\-\\/\[\]]',
    ).hasMatch(value);
  }

  bool get isFormValid =>
      hasMinLength.value &&
      hasUppercase.value &&
      hasNumber.value &&
      hasSpecialCharacter.value &&
      passwordController.text.trim().isNotEmpty &&
      confirmPasswordController.text.trim().isNotEmpty &&
      passwordController.text.trim() == confirmPasswordController.text.trim();

  void onResetPassword() {
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (password.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter password',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (confirmPassword.isEmpty) {
      Get.snackbar(
        'Error',
        'Please confirm password',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (!isFormValid) {
      Get.snackbar(
        'Error',
        'Please fulfill all password requirements',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.snackbar(
      'Success',
      'Password reset successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onInit() {
    super.onInit();
    passwordController.addListener(() {
      onPasswordChanged(passwordController.text);
      update();
    });
    confirmPasswordController.addListener(() {
      update();
    });
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
