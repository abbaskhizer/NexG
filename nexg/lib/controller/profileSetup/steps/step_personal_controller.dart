import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StepPersonalController extends GetxController {
  final currentStep = 0.obs;

  final dobController = TextEditingController(text: '15 August 1995');
  final addressController = TextEditingController(
    text: '12, Jalan Bukit Bintang, 55100 KL',
  );
  final aboutController = TextEditingController();

  final selectedGender = 'Male'.obs;
  final selectedDistrict = 'Bukit Bintang'.obs;
  final district = 'Kuala Lumpur'.obs;

  void setGender(String value) {
    selectedGender.value = value;
  }

  void setDistrict(String value) {
    selectedDistrict.value = value;
  }

  void nextStep() {
    currentStep.value++;
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    } else {
      Get.back();
    }
  }

  @override
  void onClose() {
    dobController.dispose();
    addressController.dispose();
    aboutController.dispose();
    super.onClose();
  }
}
