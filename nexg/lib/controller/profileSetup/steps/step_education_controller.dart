import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StepEducationController extends GetxController {
  final selectedEducation = 'SPM'.obs;
  final selectedField = 'Science Stream'.obs;
  final selectedExperience = '1-2 yrs'.obs;

  final institutionController = TextEditingController(
    text: 'SMK Bukit Bintang',
  );
  final yearController = TextEditingController(text: '2013');

  final educationList = const [
    'SPM',
    'STPM / Diploma',
    'Degree',
    'Masters / PhD',
    'Professional Cert',
    'Others',
  ];

  final experienceList = const ['None', '1-2 yrs', '3-5 yrs', '5+ yrs'];

  void setEducation(String value) => selectedEducation.value = value;
  void setField(String value) => selectedField.value = value;
  void setExperience(String value) => selectedExperience.value = value;

  @override
  void onClose() {
    institutionController.dispose();
    yearController.dispose();
    super.onClose();
  }
}
