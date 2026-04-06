import 'package:flutter/material.dart';

class NotificationHistoryItem {
  final String source;
  final String timeAgo;
  final String title;
  final String message;
  final String sentTo;
  final String date;
  final IconData leadingIcon;
  final bool highlightedSource;

  const NotificationHistoryItem({
    required this.source,
    required this.timeAgo,
    required this.title,
    required this.message,
    required this.sentTo,
    required this.date,
    required this.leadingIcon,
    this.highlightedSource = false,
  });
}
