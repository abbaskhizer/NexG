import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/screens/alerts/alert_nav_screen.dart';
import 'package:nexg/screens/notification_screen.dart';
import 'package:nexg/screens/profile/profile_detail_screen.dart';

class MainTopBar extends StatelessWidget {
  const MainTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Image.asset('assets/logo.png', height: 50, width: 50),
        const Spacer(),
        _circleIcon(
          onTap: () => Get.to(AlertNavScreen()),
          context,
          Icons.warning_amber_rounded,
          color: theme.brightness == Brightness.dark
              ? const Color(0xFF8F8F94)
              : const Color(0xFF667085),
        ),
        const SizedBox(width: 10),
        Stack(
          clipBehavior: Clip.none,
          children: [
            _circleIcon(
              onTap: () => Get.to(NotificationsScreen()),
              context,
              Icons.notifications_none_rounded,
              color: theme.colorScheme.primary,
            ),
            Positioned(
              right: 2,
              top: 1,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 10),
        _circleIcon(
          onTap: () => Get.to(ProfileDetailsScreen()),
          context,
          Icons.person_outline_rounded,
          color: theme.brightness == Brightness.dark
              ? const Color(0xFF8F8F94)
              : const Color(0xFF667085),
        ),
      ],
    );
  }
}

Widget _circleIcon(
  BuildContext context,
  IconData icon, {
  required Color color,
  required VoidCallback onTap,
}) {
  final theme = Theme.of(context);

  return InkWell(
    onTap: onTap,
    child: Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark
            ? Colors.white.withOpacity(0.06)
            : Colors.black.withOpacity(0.04),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    ),
  );
}
