import 'package:get/get.dart';

class HomeController extends GetxController {
  final index = 0.obs;

  void goToTab(int value) {
    index.value = value;
  }

  void onCenterTap() {
    index.value = 2;
  }
}
