import 'dart:async';
import 'package:get/get.dart';

class VideoCallController extends GetxController {
  final isMuted = false.obs;
  final isCameraOff = false.obs;
  final isFrontCamera = true.obs;

  final duration = 0.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      duration.value++;
    });
  }

  String get time {
    final m = duration.value ~/ 60;
    final s = duration.value % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  void toggleMute() => isMuted.toggle();
  void toggleCamera() => isCameraOff.toggle();
  void flipCamera() => isFrontCamera.toggle();

  void endCall() {
    _timer?.cancel();
    Get.back();
    Get.snackbar('Call Ended', 'Video call finished');
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
