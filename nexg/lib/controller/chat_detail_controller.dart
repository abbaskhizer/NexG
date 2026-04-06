import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/screens/applicantSelection/call_screen.dart';
import 'package:nexg/screens/applicantSelection/video_call_screen.dart';

class ChatMessage {
  final String text;
  final String time;
  final bool isMe;

  ChatMessage({required this.text, required this.time, required this.isMe});
}

class ChatDetailController extends GetxController {
  final TextEditingController messageController = TextEditingController();

  final companyName = 'AZ Events Sdn Bhd'.obs;
  final isOnline = true.obs;

  final messages = <ChatMessage>[
    ChatMessage(
      text: 'Hi! Thanks for applying to our event crew position.',
      time: '2:30 PM',
      isMe: false,
    ),
    ChatMessage(
      text: 'Could you share your availability for this Saturday?',
      time: '2:31 PM',
      isMe: false,
    ),
    ChatMessage(
      text: "Hi! Yes, I'm free this Saturday from 8 AM onwards.",
      time: '2:33 PM',
      isMe: true,
    ),
    ChatMessage(
      text:
          'I have experience with event setup from my previous gig at KLCC Convention Centre 🙋‍♂️',
      time: '2:34 PM',
      isMe: true,
    ),
    ChatMessage(
      text: "That's great! We'll confirm your slot shortly.",
      time: '2:35 PM',
      isMe: false,
    ),
  ].obs;

  String get receiverInitial {
    if (companyName.value.trim().isEmpty) return 'A';
    return companyName.value.trim()[0].toUpperCase();
  }

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    messages.add(
      ChatMessage(text: text, time: _formatCurrentTime(), isMe: true),
    );

    messageController.clear();
  }

  String _formatCurrentTime() {
    final now = DateTime.now();
    final hour = now.hour > 12
        ? now.hour - 12
        : now.hour == 0
        ? 12
        : now.hour;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }

  void onCallTap() {
    Get.to(CallScreen());
  }

  void onVideoCallTap() {
    Get.to(VideoCallScreen());
  }
}
