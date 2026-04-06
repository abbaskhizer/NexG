import 'package:flutter/material.dart';

class UserRowData {
  final String initials;
  final String name;
  final String role;
  final String location;
  final String status;
  final String subscription;
  final bool isNew;

  const UserRowData({
    required this.initials,
    required this.name,
    required this.role,
    required this.location,
    required this.status,
    required this.subscription,
    this.isNew = false,
  });

  bool get isActive => status.toLowerCase() == 'active';
}
