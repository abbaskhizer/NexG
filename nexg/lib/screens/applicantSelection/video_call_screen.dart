import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/applicantSelection/video_call_controller.dart';

class VideoCallScreen extends StatelessWidget {
  VideoCallScreen({super.key});

  final VideoCallController controller = Get.put(VideoCallController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          /// 🔥 Full screen video (dummy background)
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e',
              fit: BoxFit.cover,
            ),
          ),

          /// 🔥 Small preview (top right)
          Positioned(
            top: 60,
            right: 16,
            child: Container(
              width: 110,
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.black,
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              alignment: Alignment.bottomCenter,
              padding: const EdgeInsets.all(6),
              child: Text(
                'You',
                style: theme.textTheme.bodySmall?.copyWith(color: Colors.white),
              ),
            ),
          ),

          /// 🔥 Bottom controls
          Positioned(
            bottom: 30,
            left: 16,
            right: 16,
            child: Obx(
              () => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _ControlButton(
                      icon: controller.isMuted.value
                          ? Icons.mic_off
                          : Icons.mic_none,
                      label: 'Mute',
                      active: controller.isMuted.value,
                      onTap: controller.toggleMute,
                    ),
                    _ControlButton(
                      icon: controller.isCameraOff.value
                          ? Icons.videocam_off
                          : Icons.videocam_outlined,
                      label: 'Cam Off',
                      active: controller.isCameraOff.value,
                      onTap: controller.toggleCamera,
                    ),
                    _ControlButton(
                      icon: Icons.cameraswitch_outlined,
                      label: 'Flip',
                      onTap: controller.flipCamera,
                    ),
                    _EndCallButton(onTap: controller.endCall),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.label,
    this.active = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active
                  ? theme.colorScheme.primary.withOpacity(0.2)
                  : Colors.white.withOpacity(0.15),
            ),
            child: Icon(
              icon,
              color: active ? theme.colorScheme.primary : Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70),
        ),
      ],
    );
  }
}

class _EndCallButton extends StatelessWidget {
  final VoidCallback onTap;

  const _EndCallButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.red,
        ),
        child: const Icon(Icons.call_end, color: Colors.white),
      ),
    );
  }
}
