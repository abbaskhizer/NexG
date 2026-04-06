import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/alerts/alert_nav_controller.dart';

class AlertBottomNavBar extends StatelessWidget {
  const AlertBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final controller = Get.find<AlertNavController>();

    const items = <AlertBottomNavItemData>[
      AlertBottomNavItemData(
        icon: Icons.menu_book_outlined,
        activeIcon: Icons.menu_book_rounded,
        label: 'Feed',
      ),
      AlertBottomNavItemData(
        icon: Icons.warning_amber_rounded,
        activeIcon: Icons.warning_amber_rounded,
        label: 'Alerts',
        showDot: true,
      ),
      AlertBottomNavItemData(
        icon: Icons.campaign_outlined,
        activeIcon: Icons.campaign_rounded,
        label: 'Promote',
      ),
    ];

    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          border: Border(
            top: BorderSide(color: theme.dividerColor.withOpacity(.4)),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 68,
            child: Row(
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = controller.selectedIndex.value == index;

                return Expanded(
                  child: InkWell(
                    onTap: () => controller.changeIndex(index),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          margin: const EdgeInsets.only(bottom: 6),
                          width: 24,
                          height: 3,
                          decoration: BoxDecoration(
                            color: isSelected ? cs.primary : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Icon(
                              isSelected ? item.activeIcon : item.icon,
                              size: 22,
                              color: isSelected
                                  ? cs.primary
                                  : cs.onSurface.withOpacity(0.55),
                            ),
                            if (item.showDot)
                              const Positioned(
                                right: -2,
                                top: -3,
                                child: _RedDot(),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.label,
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? cs.primary
                                : cs.onSurface.withOpacity(0.55),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class AlertBottomNavItemData {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool showDot;

  const AlertBottomNavItemData({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.showDot = false,
  });
}

class _RedDot extends StatelessWidget {
  const _RedDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Colors.red,
        shape: BoxShape.circle,
      ),
    );
  }
}
