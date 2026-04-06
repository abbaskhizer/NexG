import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/model/dashboard_modal.dart';

class DashboardController extends GetxController {
  final revenue = 'RM 48.2K'.obs;
  final revenueGrowth = '+23%'.obs;

  final activeSubs = 312.obs;
  final trials = 47.obs;
  final jobsPosted = 68.obs;

  final stats = <DashboardStatModel>[
    const DashboardStatModel(
      title: 'Total Users',
      value: '12.8k',
      change: '+12%',
      icon: Icons.group_outlined,
    ),
    const DashboardStatModel(
      title: 'Paid Users',
      value: '3,214',
      change: '+8%',
      icon: Icons.workspace_premium_outlined,
    ),
  ].obs;

  final pendingTitle = '18 posts awaiting review'.obs;
  final pendingSubtitle = '4 flagged as urgent by authors'.obs;

  final chartLabels = <String>['Ju', 'Au', 'Se', 'Oc', 'No', 'De', 'Ja'].obs;
  final chartValues = <double>[18, 27, 22, 33, 30, 46, 55].obs;

  final districts = <DistrictModel>[
    const DistrictModel(
      name: 'Selangor',
      value: 12450,
      color: Color(0xFFD7F24A),
    ),
    const DistrictModel(name: 'KL', value: 9820, color: Color(0xFF8B3DFF)),
    const DistrictModel(name: 'Johor', value: 7340, color: Color(0xFFFFA500)),
    const DistrictModel(name: 'Penang', value: 5120, color: Color(0xFF3B82F6)),
    const DistrictModel(name: 'Sabah', value: 3890, color: Color(0xFFFF4D4F)),
  ].obs;

  final activities = <ActivityModel>[
    const ActivityModel(
      title: 'Aisha Binti Rahman registered',
      subtitle: 'Paid · Selangor',
      time: '12 min ago',
      icon: Icons.person_add_alt_1_rounded,
      iconColor: Color(0xFFD7F24A),
    ),
    const ActivityModel(
      title: 'Post approved — Senior Developer',
      subtitle: 'Nurul Izzah Tan · Penang',
      time: '28 min ago',
      icon: Icons.verified_outlined,
      iconColor: Color(0xFF22C55E),
    ),
    const ActivityModel(
      title: 'New subscription — Country Plan',
      subtitle: 'TechCorp Sdn Bhd · RM 599',
      time: '1 hr ago',
      icon: Icons.credit_card_outlined,
      iconColor: Color(0xFFEAB308),
    ),
    const ActivityModel(
      title: 'Chat flagged for review',
      subtitle: 'Klinik Bestari · Private Dev',
      time: '2 hr ago',
      icon: Icons.chat_bubble_outline_rounded,
      iconColor: Color(0xFF9CA3AF),
    ),
  ].obs;

  final registrations = <RegistrationModel>[
    const RegistrationModel(
      name: 'Aisha Binti Rahman',
      location: 'Selangor',
      date: '12 Jan 2024',
      status: 'Paid',
    ),
    const RegistrationModel(
      name: 'Muhammad Hafiz',
      location: 'Johor',
      date: '28 Feb 2024',
      status: 'Free',
    ),
    const RegistrationModel(
      name: 'Nurul Izzah Tan',
      location: 'Penang',
      date: '5 Mar 2024',
      status: 'Author',
    ),
    const RegistrationModel(
      name: 'Ahmad Razak',
      location: 'KL',
      date: '18 Mar 2024',
      status: 'Paid',
    ),
  ].obs;
}
