import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/Modal/map_modal.dart';
import 'package:nexg/screens/notification_screen.dart';

class MapController extends GetxController {
  final selectedView = 'Map View'.obs;
  final selectedRate = 'All Rates'.obs;
  final searchController = TextEditingController();

  final rateFilters = const ['All Rates', 'RM50-100', 'RM100-200', 'RM200+'];

  final RxList<MapMarkerModel> markers = <MapMarkerModel>[
    MapMarkerModel(title: 'RM200', top: 260, left: 50),
    MapMarkerModel(title: 'RM250', top: 320, left: 165),
    MapMarkerModel(title: 'RM100', top: 245, right: 38),
    MapMarkerModel(title: 'RM120', top: 500, left: 175),
    MapMarkerModel(title: 'RM90', top: 585, left: 95),
  ].obs;

  void changeView(String view) {
    selectedView.value = view;
  }

  void selectRate(String rate) {
    selectedRate.value = rate;
  }

  void onNotificationTap() {
    Get.to(NotificationsScreen());
  }

  void onProfileTap() {}

  void onWarningTap() {}

  void onJobCardTap() {}

  void onLocationTap() {}

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
