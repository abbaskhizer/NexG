import 'package:get/get.dart';

class StepCertificationController extends GetxController {
  final selectedItems = <String>[].obs;

  final certificationList = const [
    'Electrical Wiring (SKM)',
    'Food Handling Certificate',
    'First Aid (St. John)',
    'Forklift License',
    'Safety & Health (NIOSH)',
    'Driving License (B2/D)',
    'Construction (Green Card)',
    'IT / Computer Skills',
  ];

  void toggleItem(String item) {
    if (selectedItems.contains(item)) {
      selectedItems.remove(item);
    } else {
      selectedItems.add(item);
    }
  }

  bool isSelected(String item) => selectedItems.contains(item);
}
