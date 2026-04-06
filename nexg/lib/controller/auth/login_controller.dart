import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/auth/reset_password_controller.dart';
import 'package:nexg/screens/auth/reset_password_screen.dart';
import 'package:nexg/screens/auth/signup_screen.dart';
import 'package:nexg/screens/profileSetup/choose_plan_screen.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void onGoogleTap() {
    Get.snackbar(
      'Google Sign In',
      'Google sign in clicked',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onForgotPassword() {
    Get.to(ResetPasswordScreen());
  }

  void onCreateAccount() {
    Get.to(SignupScreen());
  }

  void onSignIn() {
    Get.to(ChoosePlanScreen());
    // final email = emailController.text.trim();
    // final password = passwordController.text.trim();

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

    // Get.snackbar(
    //   'Success',
    //   'Sign in clicked',
    //   snackPosition: SnackPosition.BOTTOM,
    // );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
