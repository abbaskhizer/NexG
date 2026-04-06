import 'package:flutter/material.dart';

class DashboardStatModel {
  final String title;
  final String value;
  final String change;
  final IconData icon;

  const DashboardStatModel({
    required this.title,
    required this.value,
    required this.change,
    required this.icon,
  });
}

class DistrictModel {
  final String name;
  final int value;
  final Color color;

  const DistrictModel({
    required this.name,
    required this.value,
    required this.color,
  });
}

class ActivityModel {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color iconColor;

  const ActivityModel({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.iconColor,
  });
}

class RegistrationModel {
  final String name;
  final String location;
  final String date;
  final String status;

  const RegistrationModel({
    required this.name,
    required this.location,
    required this.date,
    required this.status,
  });
}
