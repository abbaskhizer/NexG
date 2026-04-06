import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  final secondsRemaining = 25.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    secondsRemaining.value = 25;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        timer.cancel();
      }
    });
  }

  void onOtpChanged(String value, int index) {
    if (value.isNotEmpty && index < focusNodes.length - 1) {
      focusNodes[index + 1].requestFocus();
    }

    if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  String get otpCode {
    return otpControllers.map((e) => e.text).join();
  }

  void onVerify() {
    if (otpCode.length < 6 || otpCode.contains('')) {
      Get.snackbar(
        'Error',
        'Please enter complete 6-digit code',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.snackbar(
      'Success',
      'Code verified successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onBack() {
    Get.back();
  }

  void onResend() {
    for (final controller in otpControllers) {
      controller.clear();
    }
    focusNodes.first.requestFocus();
    startTimer();

    Get.snackbar(
      'OTP Sent',
      'A new code has been sent',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }
}
