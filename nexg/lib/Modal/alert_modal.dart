enum AlertType { critical, high }

class AlertItem {
  final String level;
  final String time;
  final String title;
  final String location;
  final AlertType type;

  AlertItem({
    required this.level,
    required this.time,
    required this.title,
    required this.location,
    required this.type,
  });
}

enum QuickActionType { critical, edit, history, escalation }

class QuickActionItem {
  final String title;
  final String subtitle;
  final QuickActionType type;

  QuickActionItem({
    required this.title,
    required this.subtitle,
    required this.type,
  });
}
