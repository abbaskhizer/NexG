import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/home_controller.dart';
import 'package:nexg/screens/bottomNav/browse_screen.dart';
import 'package:nexg/screens/bottomNav/chat_screen.dart';
import 'package:nexg/screens/bottomNav/map_screen.dart';
import 'package:nexg/screens/bottomNav/post_job_screen.dart';
import 'package:nexg/screens/bottomNav/profile_screen.dart';

import 'package:nexg/widgets/custom_bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController controller = Get.put(HomeController());

  final List<Widget> pages = [
    MapScreen(),
    BrowseScreen(),
    PostJobScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(index: controller.index.value, children: pages),
      ),
      bottomNavigationBar: CustomBottomNavBar(),
    );
  }
}
