import 'package:get/get.dart';

class JobStepLocationController extends GetxController {
  final address = ''.obs;
  final radius = 10.0.obs;

  final detectedLocation = 'Bukit Bintang, KL';
  final detectedSub = 'Wilayah Persekutuan Kuala Lumpur';

  void updateRadius(double value) {
    radius.value = value;
  }
}
