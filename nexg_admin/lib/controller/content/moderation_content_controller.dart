import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/model/moderation_modal.dart';

class ModerationContentController extends GetxController {
  final RxList<ModerationItemModel> items = <ModerationItemModel>[
    const ModerationItemModel(
      id: '1',
      type: 'Job Ad',
      region: 'Penang',
      title: 'Senior Developer Needed — Penang Tech Hub',
      author: 'Namal Izzah Tan',
      time: '2 hrs ago',
      description:
          'We are looking for an experienced Senior Developer to join our growing tech team at Penang Tech Hub. '
          'The ideal candidate should have 5+ years of experience in full-stack development, proficiency in React, Node.js, '
          'and cloud technologies. This is a full-time position with competitive salary and benefits including flexible working hours, '
          'health insurance, and annual bonuses.',
      requirements: [
        '5+ years full-stack development',
        'Proficiency in React & Node.js',
        'Experience with AWS/GCP',
        'Strong problem-solving skills',
        'Excellent communication',
      ],
      category: 'Technology',
      price: 'RM 8,000 - RM 12,000',
      badgeColor: Color(0xFFD7F24A),
      avatarText: 'N',
      avatarColor: Color(0xFF0D2A5C),
    ),
    const ModerationItemModel(
      id: '2',
      type: 'Event',
      region: 'Free',
      title: 'Free Welding Workshop — Ipoh Community Centre',
      author: 'Lee Wei Jun',
      time: '5 hrs ago',
      description:
          'Join our free community welding workshop designed for beginners and technical students. '
          'This workshop covers safety, equipment usage, and practical hands-on activities.',
      requirements: [
        'Open to beginners',
        'Safety gear provided',
        'Basic registration required',
      ],
      category: 'Workshop',
      price: 'Free',
      badgeColor: Color(0xFFFFB020),
      avatarText: 'L',
      avatarColor: Color(0xFF0D3A2A),
    ),
    const ModerationItemModel(
      id: '3',
      type: 'Advertisement',
      region: 'Whole Country',
      title: 'National IT Certification Drive 2024',
      author: 'Teck Corp Sdn Bhd',
      time: '8 hrs ago',
      description:
          'Teck Corp Sdn Bhd is proud to announce the National IT Certification Drive 2024. '
          'Get certified in AWS, Azure, Google Cloud, and CompTIA at subsidized rates. '
          'Over 50 training centres nationwide. Early bird registration opens January 15th with up to 40% discount.',
      requirements: [
        'Open to all Malaysian residents',
        'Basic computer literacy',
        'Laptop required for exams',
      ],
      category: 'Education',
      price: 'From RM 299',
      badgeColor: Color(0xFF7C3AED),
      avatarText: 'T',
      avatarColor: Color(0xFF003B49),
    ),
    const ModerationItemModel(
      id: '4',
      type: 'Job Ad',
      region: 'Melaka',
      title: 'Healthcare Workers — Immediate Hiring Melaka',
      author: 'Aisha Bhaduri',
      time: '12 hrs ago',
      description:
          'Immediate hiring for healthcare support staff in Melaka. Applicants with relevant clinical support experience are encouraged to apply.',
      requirements: [
        'Relevant healthcare experience',
        'Good communication',
        'Able to work shifts',
      ],
      category: 'Healthcare',
      price: 'RM 2,800 - RM 4,500',
      badgeColor: Color(0xFFD7F24A),
      avatarText: 'A',
      avatarColor: Color(0xFF3A1111),
    ),
  ].obs;

  final RxString selectedId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (items.isNotEmpty) {
      selectedId.value = items.first.id;
    }
  }

  List<ModerationItemModel> get pendingItems =>
      items.where((e) => !e.isApproved && !e.isDeclined).toList();

  ModerationItemModel? get selectedItem {
    try {
      return items.firstWhere((e) => e.id == selectedId.value);
    } catch (_) {
      return null;
    }
  }

  void selectItem(String id) {
    selectedId.value = id;
  }

  void setSelectedItemFromArguments(dynamic argument) {
    if (argument is ModerationItemModel) {
      selectedId.value = argument.id;
    }
  }

  void approveItem(String id) {
    final index = items.indexWhere((e) => e.id == id);
    if (index == -1) return;

    items[index] = items[index].copyWith(isApproved: true, isDeclined: false);
    items.refresh();
  }

  void declineItem(String id) {
    final index = items.indexWhere((e) => e.id == id);
    if (index == -1) return;

    items[index] = items[index].copyWith(isApproved: false, isDeclined: true);
    items.refresh();
  }

  void approveSelected() {
    if (selectedId.value.isEmpty) return;
    approveItem(selectedId.value);
  }

  void declineSelected() {
    if (selectedId.value.isEmpty) return;
    declineItem(selectedId.value);
  }
}
