import 'package:get/get.dart';

class StepSkillsController extends GetxController {
  final selectedSkills = <String>[].obs;
  final selectedJobTypes = <String>[].obs;

  final eventSkills = const [
    'Event Setup',
    'Crowd Management',
    'Catering',
    'Registration',
  ];

  final logisticsSkills = const ['Warehouse', 'Delivery', 'Loading', 'Packing'];

  final homeServices = const [
    'Curtain Install',
    'Plumbing',
    'Electrical',
    'Cleaning',
  ];

  final adminOffice = const [
    'Data Entry',
    'Filing',
    'Reception',
    'Customer Service',
  ];

  final preferredJobTypes = const [
    'Full Time',
    'Part Time',
    'Freelance',
    'Daily Pay',
    'Internship',
  ];

  @override
  void onInit() {
    super.onInit();

    selectedSkills.addAll(['Event Setup', 'Warehouse', 'Delivery']);

    selectedJobTypes.addAll(['Full Time', 'Part Time', 'Freelance']);
  }

  void toggleSkill(String value) {
    if (selectedSkills.contains(value)) {
      selectedSkills.remove(value);
    } else {
      selectedSkills.add(value);
    }
  }

  void toggleJobType(String value) {
    if (selectedJobTypes.contains(value)) {
      selectedJobTypes.remove(value);
    } else {
      selectedJobTypes.add(value);
    }
  }

  bool isSkillSelected(String value) => selectedSkills.contains(value);
  bool isJobTypeSelected(String value) => selectedJobTypes.contains(value);
}
