import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobStepDetailController extends GetxController {
  final jobTitleController = TextEditingController();
  final payRateController = TextEditingController(text: '150');
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final descriptionController = TextEditingController();

  final selectedJobType = 'Daily Pay'.obs;
  final selectedCategory = RxnString();
  final selectedPayType = 'per day'.obs;

  final refreshData = 0.obs;

  final jobTypes = const [
    'Full Time',
    'Part Time',
    'Internship',
    'Freelance',
    'Daily Pay',
  ];

  final categories = const [
    'Event',
    'Construction',
    'Delivery',
    'Office',
    'Other',
  ];

  final payTypes = const ['per hour', 'per day', 'per week', 'per month'];

  void selectJobType(String type) {
    selectedJobType.value = type;
  }

  void selectCategory(String? value) {
    selectedCategory.value = value;
  }

  void selectPayType(String? value) {
    if (value != null) {
      selectedPayType.value = value;
    }
  }

  void _notifyReview() {
    refreshData.value++;
  }

  @override
  void onInit() {
    super.onInit();
    jobTitleController.addListener(_notifyReview);
    payRateController.addListener(_notifyReview);
    startDateController.addListener(_notifyReview);
    endDateController.addListener(_notifyReview);
    descriptionController.addListener(_notifyReview);
  }

  @override
  void onClose() {
    jobTitleController.dispose();
    payRateController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
