import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/alerts/alert_nav_controller.dart';
import 'package:nexg/screens/alerts/feed_screen.dart';
import 'package:nexg/screens/alerts/alert_screen.dart';
import 'package:nexg/screens/alerts/promote_screen.dart';
import 'package:nexg/widgets/alert_bottom_nav_bar.dart';

class AlertNavScreen extends StatelessWidget {
  AlertNavScreen({super.key});

  final AlertNavController controller = Get.put(AlertNavController());

  final List<Widget> pages = [
    const FeedScreen(),
    const AlertScreen(),
    const PromoteScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: pages,
        ),
        bottomNavigationBar: const AlertBottomNavBar(),
      ),
    );
  }
}
