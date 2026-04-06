import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/screens/auth/login_screen.dart';

class OnBoardingController extends GetxController {
  final PageController pageController = PageController();

  RxInt currentPage = 0.obs;

  final List<Map<String, String>> onboardingData = [
    {
      'image': 'assets/on_boarding1.png',
      'title1': 'Discover ',
      'title2': 'opportunities',
      'title3': 'around you',
      'description':
          'Find gigs, part-time, freelance & full-time jobs near your location across Malaysia',
      'buttonText': 'Next',
    },
    {
      'image': 'assets/on_boarding2.png',
      'title1': 'Connect ',
      'title2': 'face to face',
      'title3': 'anywhere',
      'description':
          'Real-time video, audio calls & in-app chat with employers and community members',
      'buttonText': 'Next',
    },
    {
      'image': 'assets/on_boarding3.png',
      'title1': 'One app, ',
      'title2': 'endless possibilities',
      'title3': '',
      'description':
          'Jobs, events, community & learning — built for Malaysian youth, powered by local councils',
      'buttonText': 'Get Started',
    },
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < onboardingData.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Get.offAll(() => LoginScreen());
    }
  }

  void skip() {
    pageController.animateToPage(
      onboardingData.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
