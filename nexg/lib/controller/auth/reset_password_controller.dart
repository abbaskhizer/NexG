import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/screens/auth/create_new_password_screen.dart';

class ResetPasswordController extends GetxController {
  final emailController = TextEditingController();

  void onBack() {
    Get.back();
  }

  void onSendCode() {
    // final email = emailController.text.trim();

    // if (email.isEmpty) {
    //   Get.snackbar(
    //     'Error',
    //     'Please enter email address',
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return;
    // }

    // Get.to(() => OtpScreen());
    Get.to(CreateNewPasswordScreen());
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
