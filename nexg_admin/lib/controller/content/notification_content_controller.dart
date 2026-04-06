import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/model/notification_modal.dart';

class NotificationsContentController extends GetxController {
  final RxBool showCreate = true.obs;
  final RxBool isUrgent = false.obs;

  final TextEditingController titleController = TextEditingController(
    text: 'staff casual fri...',
  );
  final TextEditingController messageController = TextEditingController();

  final RxnString selectedState = RxnString();

  final List<String> stateGroups = const [
    'Select followers group',
    'All Users',
    'Job Seekers',
    'Residents',
    'Vendors',
  ];

  final RxList<NotificationHistoryItem>
  historyItems = <NotificationHistoryItem>[
    const NotificationHistoryItem(
      source: 'GOVT',
      timeAgo: '1h',
      title: 'Road closure -- Jalan Sultan Ismail',
      message:
          'Due to scheduled maintenance, Jalan Sultan Ismail will be closed from 10PM tonight until 5AM',
      sentTo: 'All Users',
      date: '2 May 2024',
      leadingIcon: Icons.warning_amber_rounded,
    ),
    const NotificationHistoryItem(
      source: 'BINGO',
      timeAgo: '3h',
      title: 'New job opportunities in tech sector',
      message:
          'Multiple tech companies are hiring in the Kuala Lumpur area. Positions available in software',
      sentTo: 'Job Seekers',
      date: '2 May 2024',
      leadingIcon: Icons.work_outline_rounded,
    ),
    const NotificationHistoryItem(
      source: 'HEALTH',
      timeAgo: '5h',
      title: 'Community health screening event',
      message:
          'Free health screening available at the community hall this weekend. Blood pressure, glucose, and',
      sentTo: 'Residents',
      date: '1 May 2024',
      leadingIcon: Icons.favorite_border_rounded,
    ),
    const NotificationHistoryItem(
      source: 'ALERT',
      timeAgo: '6h',
      title: 'Flash flood warning -- low areas',
      message:
          'Heavy rainfall expected in low-lying areas. Residents are advised to stay alert and move to higher',
      sentTo: 'All Users',
      date: '1 May 2024',
      leadingIcon: Icons.location_on_outlined,
      highlightedSource: true,
    ),
  ].obs;

  void toggleTab(bool createTab) {
    showCreate.value = createTab;
  }

  void changeState(String? value) {
    selectedState.value = value;
  }

  void changePriority(bool urgent) {
    isUrgent.value = urgent;
  }

  void sendNotification() {
    final title = titleController.text.trim();
    final message = messageController.text.trim();
    final sentTo = selectedState.value ?? 'All Users';

    if (title.isEmpty || message.isEmpty) {
      Get.snackbar(
        'Missing fields',
        'Please enter title and message',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    historyItems.insert(
      0,
      NotificationHistoryItem(
        source: isUrgent.value ? 'ALERT' : 'SYSTEM',
        timeAgo: 'Now',
        title: title,
        message: message,
        sentTo: sentTo,
        date: 'Today',
        leadingIcon: isUrgent.value
            ? Icons.warning_amber_rounded
            : Icons.notifications_none_rounded,
        highlightedSource: isUrgent.value,
      ),
    );

    messageController.clear();
    titleController.clear();
    selectedState.value = null;
    isUrgent.value = false;
    showCreate.value = false;

    Get.snackbar(
      'Success',
      'Notification sent successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    titleController.dispose();
    messageController.dispose();
    super.onClose();
  }
}
