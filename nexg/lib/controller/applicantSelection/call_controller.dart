import 'dart:async';
import 'package:get/get.dart';

class CallController extends GetxController {
  final name = 'Sarah'.obs;
  final initials = 'AF'.obs;
  final location = 'Kuala Lumpur'.obs;

  final isMuted = false.obs;
  final isSpeakerOn = false.obs;

  final duration = 0.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      duration.value++;
    });
  }

  String get formattedTime {
    final minutes = duration.value ~/ 60;
    final seconds = duration.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void toggleMute() {
    isMuted.value = !isMuted.value;
  }

  void toggleSpeaker() {
    isSpeakerOn.value = !isSpeakerOn.value;
  }

  void endCall() {
    _timer?.cancel();
    Get.back();
    Get.snackbar(
      'Call Ended',
      'Call with ${name.value} ended',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
