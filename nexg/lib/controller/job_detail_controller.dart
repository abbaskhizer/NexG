import 'package:get/get.dart';
import 'package:nexg/Modal/job_modal.dart';
import 'package:nexg/screens/job_applied_successfull_screen.dart';

class JobDetailsController extends GetxController {
  late JobModel job;

  @override
  void onInit() {
    super.onInit();
    job = Get.arguments as JobModel;
  }

  void onBackTap() {
    Get.back();
  }

  void onShareTap() {}

  void onApplyTap() {
    Get.to(JobAppliedSuccessScreen());
  }
}
