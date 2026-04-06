import 'package:flutter/material.dart';
import 'package:get/get.dart';

const Color kPrimaryColor = Color(0xFFD7F24A);

class RaiseAlertController extends GetxController {
  final selectedLevel = 'high'.obs;
  final selectedRegions = <String>[].obs;
  final selectedSources = <String>[].obs;

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final levels = ['critical', 'high', 'normal'];
  final regions = ['Riyadh', 'Jeddah', 'Dammam', 'Makkah', 'Madinah'];
  final sources = ['JBSN', 'IYRES', 'IYC KUL'];

  void selectLevel(String value) {
    selectedLevel.value = value;
  }

  void toggleSource(String value) {
    if (selectedSources.contains(value)) {
      selectedSources.remove(value);
    } else {
      selectedSources.add(value);
    }
  }

  void openRegionPicker() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade600,
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Select Regions',
                style: Get.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              ...regions.map(
                (region) => Obx(
                  () => CheckboxListTile(
                    value: selectedRegions.contains(region),
                    onChanged: (_) {
                      if (selectedRegions.contains(region)) {
                        selectedRegions.remove(region);
                      } else {
                        selectedRegions.add(region);
                      }
                    },
                    activeColor: kPrimaryColor,
                    checkColor: Colors.black,
                    title: Text(region),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void submitAlert() {
    if (titleController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation',
        'Please enter alert title',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (descriptionController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation',
        'Please enter alert description',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.snackbar(
      'Success',
      'Alert broadcasted successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
