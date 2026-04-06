import 'package:get/get.dart';
import 'package:nexg/Modal/notification_item.dart';

class NotificationsController extends GetxController {
  final selectedFilter = 'All'.obs;

  final filters = ['All', 'Jobs', 'Messages', 'Updates'];

  final notifications = <NotificationItem>[
    NotificationItem(
      title: 'New job near you',
      subtitle: 'Event crew needed this weekend in KL - RM150/day',
      time: '15 min ago',
      image: 'assets/n1.png',
      isUnread: true,
      type: 'Jobs',
    ),
    NotificationItem(
      title: 'Application approved!',
      subtitle: 'KL Events Sdn Bhd accepted your application for Event Crew',
      time: '1h ago',
      image: 'assets/n2.png',
      isUnread: true,
      type: 'Updates',
    ),
    NotificationItem(
      title: 'New message',
      subtitle: 'HomeFix Pro sent you a message about Curtain Installation',
      time: '2h ago',
      image: 'assets/n3.png',
      isUnread: false,
      type: 'Messages',
    ),
    NotificationItem(
      title: 'Jobs matching your skills',
      subtitle: '5 new warehouse jobs in Petaling Jaya area',
      time: '4h ago',
      image: 'assets/n4.png',
      isUnread: false,
      type: 'Jobs',
    ),
    NotificationItem(
      title: 'Job expiring soon',
      subtitle: 'Delivery Runner position closes in 2 hours',
      time: '5h ago',
      image: 'assets/n5.png',
      isUnread: false,
      type: 'Updates',
    ),
    NotificationItem(
      title: 'Government update',
      subtitle: 'New PERKESO coverage for gig workers - check eligibility',
      time: '1d ago',
      image: 'assets/n2.png',
      isUnread: false,
      type: 'Updates',
    ),
  ].obs;

  void changeFilter(String value) {
    selectedFilter.value = value;
  }

  List<NotificationItem> get filteredNotifications {
    if (selectedFilter.value == 'All') {
      return notifications;
    }

    return notifications
        .where((item) => item.type == selectedFilter.value)
        .toList();
  }

  bool get hasUnread => notifications.any((item) => item.isUnread);

  void markAllRead() {
    final updated = notifications.map((item) {
      return NotificationItem(
        title: item.title,
        subtitle: item.subtitle,
        time: item.time,
        image: item.image,
        isUnread: false,
        type: item.type,
      );
    }).toList();

    notifications.assignAll(updated);
  }
}
