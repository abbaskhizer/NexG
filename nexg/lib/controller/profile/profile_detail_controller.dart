import 'package:get/get.dart';

class ProfileDetailsController extends GetxController {
  final name = 'Ahmad Rizal'.obs;
  final email = 'ahmad.rizal@email.com'.obs;
  final phone = '+62 812 3456 7890'.obs;
  final dob = '15 March 1995'.obs;
  final location = 'Jakarta, Indonesia'.obs;

  void onBack() => Get.back();

  void onSave() {}
}
