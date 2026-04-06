import 'package:get/get.dart';
import 'package:nexg/screens/home_screen.dart';

class SuccessController extends GetxController {
  final loading = false.obs;

  void onExploreNow() {
    Get.to(HomeScreen());
  }
}
