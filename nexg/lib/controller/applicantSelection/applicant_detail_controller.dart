import 'package:get/get.dart';
import 'package:nexg/screens/chat_detail_screen.dart';

class ApplicantDetailController extends GetxController {
  final initials = 'SC'.obs;
  final name = 'Sarah Chen'.obs;
  final role = 'Senior UI/UX Designer'.obs;
  final shortListed = true.obs;
  final matchPercent = '92% Match'.obs;

  final email = 'sarah.chen@gmail.com'.obs;
  final phone = '+1 (415) 892-3047'.obs;

  final experience = '6 Years at Dropbox'.obs;
  final education = 'M.Des, Interaction Design — CMU'.obs;
  final expectedSalary = '\$125,000 - \$145,000'.obs;
  final noticePeriod = '2 Weeks'.obs;
  final portfolio = 'sarahchen.design'.obs;

  final skills = <String>[
    'Figma',
    'Prototyping',
    'User Research',
    'Design Systems',
    'Framer',
  ].obs;

  final whyInterested =
      '''I am passionate about creating intuitive digital experiences that bridge the gap between user needs and business goals. At Dropbox, I led the redesign of the sharing flow which increased collaboration by 34%.'''
          .obs;

  final resumeName = 'Resume_ Sarah_Chen_.pdf'.obs;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args != null) {
      initials.value = args['initials'] ?? initials.value;
      name.value = args['name'] ?? name.value;
      role.value = args['role'] ?? role.value;
      email.value = args['email'] ?? email.value;
      phone.value = args['phone'] ?? phone.value;
      experience.value = args['experience'] ?? experience.value;
      education.value = args['education'] ?? education.value;
      expectedSalary.value = args['expectedSalary'] ?? expectedSalary.value;
      noticePeriod.value = args['noticePeriod'] ?? noticePeriod.value;
      portfolio.value = args['portfolio'] ?? portfolio.value;
      whyInterested.value = args['whyInterested'] ?? whyInterested.value;
      resumeName.value = args['resumeName'] ?? resumeName.value;
      matchPercent.value = args['matchPercent'] ?? matchPercent.value;
      shortListed.value = args['shortListed'] ?? shortListed.value;

      if (args['skills'] != null) {
        skills.assignAll(List<String>.from(args['skills']));
      }
    }
  }

  void downloadResume() {
    Get.snackbar(
      'Resume',
      'Downloading ${resumeName.value}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void startChat() {
    Get.to(ChatDetailScreen());
  }
}
