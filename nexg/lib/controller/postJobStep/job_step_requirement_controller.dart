import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobStepRequirementsController extends GetxController {
  final skillsController = TextEditingController();
  final specialRequirementsController = TextEditingController();

  final selectedSkills = <String>['Physical Fitness', 'Communication'].obs;

  final allSkills = <String>[
    'Physical Fitness',
    'Communication',
    'Teamwork',
    'Punctuality',
    'Customer Service',
    'Leadership',
  ];

  final experienceLevels = const ['No Experience', '1-2 Years', '3+ Years'];

  final selectedExperience = 'No Experience'.obs;

  void removeSkill(String skill) {
    selectedSkills.remove(skill);
  }

  void addSkill(String skill) {
    final value = skill.trim();
    if (value.isEmpty) return;
    if (!selectedSkills.contains(value)) {
      selectedSkills.add(value);
    }
    skillsController.clear();
  }

  void selectExperience(String level) {
    selectedExperience.value = level;
  }

  @override
  void onClose() {
    skillsController.dispose();
    specialRequirementsController.dispose();
    super.onClose();
  }
}
