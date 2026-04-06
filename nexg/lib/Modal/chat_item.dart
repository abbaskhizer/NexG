class ChatItem {
  final String companyName;
  final String jobTitle;
  final String message;
  final String time;
  final String avatarLetter;
  final int unreadCount;
  final String? statusText;
  final bool isHighlighted;
  final bool hasUnread;
  final bool isApproved;
  final bool isPending;

  ChatItem({
    required this.companyName,
    required this.jobTitle,
    required this.message,
    required this.time,
    required this.avatarLetter,
    this.unreadCount = 0,
    this.statusText,
    this.isHighlighted = false,
    this.hasUnread = false,
    this.isApproved = false,
    this.isPending = false,
  });
}
