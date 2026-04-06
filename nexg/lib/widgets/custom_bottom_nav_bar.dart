import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/home_controller.dart';

class CustomBottomNavBar extends StatelessWidget {
  CustomBottomNavBar({super.key});

  final HomeController c = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final barColor = theme.cardColor;
    final inactive = cs.onSurface.withOpacity(0.45);
    final shadow = theme.brightness == Brightness.dark
        ? Colors.black.withOpacity(0.35)
        : Colors.black.withOpacity(0.08);

    return Obx(() {
      final currentIndex = c.index.value;

      return Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          SafeArea(
            top: false,
            child: Container(
              height: 88,
              width: double.infinity,
              decoration: BoxDecoration(
                color: barColor,

                boxShadow: [
                  BoxShadow(
                    color: shadow,
                    blurRadius: 18,
                    offset: const Offset(0, -6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _NavItem(
                      icon: 'assets/map.png',
                      label: "Map",
                      active: currentIndex == 0,
                      onPressed: () => c.goToTab(0),
                      inactiveColor: inactive,
                    ),
                  ),
                  Expanded(
                    child: _NavItem(
                      icon: 'assets/search.png',
                      label: "Browse",
                      active: currentIndex == 1,
                      onPressed: () => c.goToTab(1),
                      inactiveColor: inactive,
                    ),
                  ),

                  const Expanded(child: SizedBox()),

                  Expanded(
                    child: _NavItem(
                      icon: 'assets/chat.png',
                      label: "Chat",
                      active: currentIndex == 3,
                      onPressed: () => c.goToTab(3),
                      inactiveColor: inactive,
                      // badgeCount: 2,
                    ),
                  ),
                  Expanded(
                    child: _NavItem(
                      icon: 'assets/person.png',
                      label: "Profile",
                      active: currentIndex == 4,
                      onPressed: () => c.goToTab(4),
                      inactiveColor: inactive,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: c.onCenterTap,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: cs.primary,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Image.asset(
                    'assets/add.png',
                    height: 26,
                    width: 26,
                    color: cs.onPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool active;
  final VoidCallback onPressed;
  final Color inactiveColor;
  final int? badgeCount;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onPressed,
    required this.inactiveColor,
    this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(
                  icon,
                  height: 24,
                  width: 24,
                  color: active ? cs.primary : inactiveColor,
                ),

                if (badgeCount != null)
                  Positioned(
                    right: -8,
                    top: -6,
                    child: Container(
                      width: 16,
                      height: 16,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: cs.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$badgeCount',
                        style: TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.w700,
                          color: cs.onPrimary,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: active ? cs.primary : inactiveColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
