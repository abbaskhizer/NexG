import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/screens/auth/otp_screen.dart';

class SignupController extends GetxController {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;
  final isTermsAccepted = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  void toggleTerms(bool? value) {
    isTermsAccepted.value = value ?? false;
  }

  void onBack() {
    Get.back();
  }

  void onGoogleSignup() {
    Get.snackbar(
      'Google Sign Up',
      'Google sign up clicked',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onSignIn() {
    Get.back();
  }

  void onGetStarted() {
    Get.to(OtpScreen());
    // final fullName = fullNameController.text.trim();
    // final email = emailController.text.trim();
    // final password = passwordController.text.trim();
    // final confirmPassword = confirmPasswordController.text.trim();

    // if (fullName.isEmpty) {
    //   Get.snackbar(
    //     'Error',
    //     'Please enter full name',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }

    // if (email.isEmpty) {
    //   Get.snackbar(
    //     'Error',
    //     'Please enter email address',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }

    // if (password.isEmpty) {
    //   Get.snackbar(
    //     'Error',
    //     'Please enter password',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }

    // if (confirmPassword.isEmpty) {
    //   Get.snackbar(
    //     'Error',
    //     'Please confirm password',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }

    // if (password != confirmPassword) {
    //   Get.snackbar(
    //     'Error',
    //     'Passwords do not match',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }

    // if (!isTermsAccepted.value) {
    //   Get.snackbar(
    //     'Error',
    //     'Please accept Terms & Privacy Policy',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }

    // Get.snackbar(
    //   'Success',
    //   'Account created successfully',
    //   snackPosition: SnackPosition.BOTTOM,
    // );
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
