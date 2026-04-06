import 'package:flutter/material.dart';

class ModerationItemModel {
  final String id;
  final String type;
  final String region;
  final String title;
  final String author;
  final String time;
  final String description;
  final List<String> requirements;
  final String category;
  final String price;
  final Color badgeColor;
  final String avatarText;
  final Color avatarColor;
  final bool isApproved;
  final bool isDeclined;

  const ModerationItemModel({
    required this.id,
    required this.type,
    required this.region,
    required this.title,
    required this.author,
    required this.time,
    required this.description,
    required this.requirements,
    required this.category,
    required this.price,
    required this.badgeColor,
    required this.avatarText,
    required this.avatarColor,
    this.isApproved = false,
    this.isDeclined = false,
  });

  ModerationItemModel copyWith({
    String? id,
    String? type,
    String? region,
    String? title,
    String? author,
    String? time,
    String? description,
    List<String>? requirements,
    String? category,
    String? price,
    Color? badgeColor,
    String? avatarText,
    Color? avatarColor,
    bool? isApproved,
    bool? isDeclined,
  }) {
    return ModerationItemModel(
      id: id ?? this.id,
      type: type ?? this.type,
      region: region ?? this.region,
      title: title ?? this.title,
      author: author ?? this.author,
      time: time ?? this.time,
      description: description ?? this.description,
      requirements: requirements ?? this.requirements,
      category: category ?? this.category,
      price: price ?? this.price,
      badgeColor: badgeColor ?? this.badgeColor,
      avatarText: avatarText ?? this.avatarText,
      avatarColor: avatarColor ?? this.avatarColor,
      isApproved: isApproved ?? this.isApproved,
      isDeclined: isDeclined ?? this.isDeclined,
    );
  }
}
