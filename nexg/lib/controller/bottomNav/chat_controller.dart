import 'package:get/get.dart';
import 'package:nexg/Modal/chat_item.dart';

class ChatController extends GetxController {
  final selectedIndex = 3.obs;
  final searchText = ''.obs;

  final chats = <ChatItem>[
    ChatItem(
      companyName: 'KL Events Sdn Bhd',
      jobTitle: 'Event Crew',
      message: 'Can you start ',
      time: '10:30 AM',
      avatarLetter: 'K',
      unreadCount: 2,
      hasUnread: true,
    ),
    ChatItem(
      companyName: 'HomeFix Pro',
      jobTitle: 'Curtain Installation',
      message: 'Please bring your own tools.',
      time: '9:15 AM',
      avatarLetter: 'H',
    ),
    ChatItem(
      companyName: 'SwiftGo MY',
      jobTitle: 'Delivery Runner',
      message: 'Pending approval',
      time: 'Yesterday',
      avatarLetter: 'S',
      isHighlighted: true,
      isPending: true,
      statusText: 'Pending approval',
    ),
    ChatItem(
      companyName: 'LogiStore Sdn Bhd',
      jobTitle: 'Warehouse Assistant',
      message: 'Not approved',
      time: 'Yesterday',
      avatarLetter: 'L',
      isHighlighted: true,
      isApproved: false,
      statusText: 'Not approved',
    ),
  ].obs;

  List<ChatItem> get filteredChats {
    if (searchText.value.trim().isEmpty) return chats;

    return chats.where((item) {
      final query = searchText.value.toLowerCase();
      return item.companyName.toLowerCase().contains(query) ||
          item.jobTitle.toLowerCase().contains(query) ||
          item.message.toLowerCase().contains(query);
    }).toList();
  }

  void onSearchChanged(String value) {
    searchText.value = value;
  }
}
