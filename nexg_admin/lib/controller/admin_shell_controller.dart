import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/model/sidebar_item.dart';

class AdminShellController extends GetxController {
  int selectedIndex = 0;
  bool isModerationReviewOpen = false;

  final items = const [
    SidebarItemModel(title: 'Dashboard', icon: Icons.dashboard_outlined),
    SidebarItemModel(title: 'Users', icon: Icons.group_outlined),
    SidebarItemModel(title: 'Jobs', icon: Icons.work_outline),
    SidebarItemModel(title: 'Moderation', icon: Icons.shield_outlined),
    SidebarItemModel(title: 'Notifications', icon: Icons.notifications_none),
    SidebarItemModel(title: 'Reports', icon: Icons.bar_chart_outlined),
  ];

  void changeIndex(int index) {
    selectedIndex = index;

    if (index != 3) {
      isModerationReviewOpen = false;
    }

    update();
  }

  void openModerationReview() {
    selectedIndex = 3;
    isModerationReviewOpen = true;
    update();
  }

  void closeModerationReview() {
    isModerationReviewOpen = false;
    update();
  }
}
