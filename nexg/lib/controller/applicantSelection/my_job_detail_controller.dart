import 'package:get/get.dart';
import 'package:nexg/Modal/application_modal.dart';
import 'package:nexg/screens/applicantSelection/applicant_detail_screen.dart';

class MyJobDetailsController extends GetxController {
  final title = 'Senior UI Designer'.obs;
  final location = 'Jakarta'.obs;
  final workType = 'Full-time'.obs;

  final applicantsCount = 4.obs;
  final viewsCount = 156.obs;

  final applicants = <ApplicantModel>[
    ApplicantModel(
      initials: 'SC',
      name: 'Sarah Chen',
      role: 'Senior UI Designer at Grab',
      experience: '6 years',
      appliedAgo: '2 days ago',
      badge: 'New',
    ),
    ApplicantModel(
      initials: 'BS',
      name: 'Budi Santoso',
      role: 'UI Designer at Tokopedia',
      experience: '4 years',
      appliedAgo: '3 days ago',
    ),
    ApplicantModel(
      initials: 'MW',
      name: 'Mei Lin Wong',
      role: 'Design Lead at Traveloka',
      experience: '8 years',
      appliedAgo: '3 days ago',
      badge: 'Shortlisted',
    ),
    ApplicantModel(
      initials: 'RP',
      name: 'Rina Putri',
      role: 'Junior Designer at Dana',
      experience: '3 years',
      appliedAgo: '5 days ago',
    ),
  ].obs;

  void closeJob() {
    Get.snackbar(
      'Close Job',
      'Job has been closed',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void completeJob() {
    Get.snackbar(
      'Complete Job',
      'Job marked as completed',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void openApplicant(ApplicantModel applicant) {
    Get.to(ApplicantDetailScreen());
  }
}
