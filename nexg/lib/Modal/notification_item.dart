class NotificationItem {
  final String title;
  final String subtitle;
  final String time;
  final String image;
  final bool isUnread;
  final String type;

  NotificationItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.image,
    required this.isUnread,
    required this.type,
  });
}
