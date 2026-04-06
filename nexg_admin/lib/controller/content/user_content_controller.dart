import 'package:get/get.dart';
import 'package:nexg_admin/model/user_modal.dart';

class UsersController extends GetxController {
  final selectedTab = 'All'.obs;

  final RxList<UserRowData> allUsers = <UserRowData>[
    const UserRowData(
      initials: 'A',
      name: 'Amira Binti Rahman',
      role: 'Admin',
      location: 'Kuala Lumpur',
      status: 'Active',
      subscription: 'Paid',
      isNew: true,
    ),
    const UserRowData(
      initials: 'M',
      name: 'Muhammad Hafiz',
      role: 'Moderator',
      location: 'Selangor',
      status: 'Active',
      subscription: 'Free',
    ),
    const UserRowData(
      initials: 'N',
      name: 'Nurul Iman Tan',
      role: 'Employer',
      location: 'Penang',
      status: 'Active',
      subscription: 'Paid',
      isNew: true,
    ),
    const UserRowData(
      initials: 'A',
      name: 'Ahmad Razak',
      role: 'User',
      location: 'Johor',
      status: 'Inactive',
      subscription: 'Paid',
    ),
    const UserRowData(
      initials: 'S',
      name: 'Siti Khadijah',
      role: 'User',
      location: 'Melaka',
      status: 'Active',
      subscription: 'Paid',
    ),
    const UserRowData(
      initials: 'L',
      name: 'Lee Wei San',
      role: 'Employer',
      location: 'KL',
      status: 'Active',
      subscription: 'Paid',
    ),
    const UserRowData(
      initials: 'P',
      name: 'Priya Devi',
      role: 'User',
      location: 'Perai',
      status: 'Active',
      subscription: 'Free',
      isNew: true,
    ),
    const UserRowData(
      initials: 'F',
      name: 'Farid Anandar',
      role: 'User',
      location: 'Kluang',
      status: 'Active',
      subscription: 'Free',
    ),
  ].obs;

  void changeTab(String tab) {
    selectedTab.value = tab;
  }

  List<UserRowData> get filteredUsers {
    if (selectedTab.value == 'New') {
      return allUsers.where((e) => e.isNew).toList();
    }
    return allUsers;
  }

  int get activeCount =>
      allUsers.where((e) => e.status.toLowerCase() == 'active').length;

  int get inactiveCount =>
      allUsers.where((e) => e.status.toLowerCase() == 'inactive').length;
}
