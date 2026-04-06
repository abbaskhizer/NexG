import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/controller/admin_shell_controller.dart';
import 'package:nexg_admin/screens/content/Moderation/moderation_review_content.dart';
import 'package:nexg_admin/screens/content/dashboard_content.dart';
import 'package:nexg_admin/screens/content/job_content.dart';
import 'package:nexg_admin/screens/content/moderation_content.dart';
import 'package:nexg_admin/screens/content/notification_content.dart';
import 'package:nexg_admin/screens/content/reports_content.dart';
import 'package:nexg_admin/screens/content/user_content.dart';
import 'package:nexg_admin/utils.dart/size_config.dart';
import 'package:nexg_admin/widgets/header.dart';

class AdminShellScreen extends StatelessWidget {
  AdminShellScreen({super.key});

  final AdminShellController controller = Get.put(AdminShellController());

  bool get isCompactWeb => SizeConfig.screenWidth < 1200;

  double get sidebarWidth => isCompactWeb ? 90 : 250;
  double get pagePadding => 20;

  Widget _getContentScreen(AdminShellController controller) {
    switch (controller.selectedIndex) {
      case 0:
        return const DashboardContentScreen();
      case 1:
        return const UsersContentScreen();
      case 2:
        return JobsContentScreen();
      case 3:
        return controller.isModerationReviewOpen
            ? const ModerationReviewContentScreen()
            : const ModerationContentScreen();
      case 4:
        return const NotificationsContentScreen();
      case 5:
        return ReportsContentScreen();
      default:
        return const DashboardContentScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const Header(),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: sidebarWidth,
                    child: _Sidebar(isCompact: isCompactWeb),
                  ),
                  Expanded(
                    child: GetBuilder<AdminShellController>(
                      builder: (controller) {
                        final isModerationReview =
                            controller.selectedIndex == 3 &&
                            controller.isModerationReviewOpen;

                        return Container(
                          alignment: Alignment.topLeft,
                          padding: isModerationReview
                              ? EdgeInsets.zero
                              : EdgeInsets.all(pagePadding),
                          child: _getContentScreen(controller),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  final bool isCompact;

  const _Sidebar({required this.isCompact});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return GetBuilder<AdminShellController>(
      builder: (controller) {
        return Container(
          height: double.infinity,
          padding: EdgeInsets.only(
            left: isCompact ? 10 : 16,
            right: isCompact ? 10 : 16,
            top: 0,
            bottom: 18,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF050505),
            border: Border(
              right: BorderSide(color: theme.dividerColor.withOpacity(.22)),
            ),
          ),
          child: Column(
            crossAxisAlignment: isCompact
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              if (isCompact) ...[
                const SizedBox(height: 12),
                Container(
                  height: 38,
                  width: 38,
                  decoration: BoxDecoration(
                    color: primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.people_alt_outlined,
                    color: Colors.black,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 20),
              ] else
                const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  itemCount: controller.items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = controller.items[index];
                    final isSelected = controller.selectedIndex == index;

                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => controller.changeIndex(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: EdgeInsets.symmetric(
                          horizontal: isCompact ? 0 : 14,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? theme.cardColor
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: isCompact
                            ? Center(
                                child: Icon(
                                  item.icon,
                                  size: 20,
                                  color: isSelected ? primary : Colors.white54,
                                ),
                              )
                            : Row(
                                children: [
                                  Icon(
                                    item.icon,
                                    size: 20,
                                    color: isSelected
                                        ? primary
                                        : Colors.white54,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontSize: SizeConfig.sp(
                                              14,
                                              baseWidth: 1440,
                                            ),
                                            color: isSelected
                                                ? Colors.white
                                                : Colors.white54,
                                            fontWeight: isSelected
                                                ? FontWeight.w600
                                                : FontWeight.w400,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Divider(color: theme.dividerColor.withOpacity(.18)),
              const SizedBox(height: 8),
              _BottomItem(
                icon: Icons.help_outline,
                title: isCompact ? '' : 'Help',
                isCompact: isCompact,
              ),
              const SizedBox(height: 12),
              _BottomItem(
                icon: Icons.logout,
                title: isCompact ? '' : 'Log out',
                isCompact: isCompact,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BottomItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isCompact;

  const _BottomItem({
    required this.icon,
    required this.title,
    required this.isCompact,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (isCompact) {
      return Center(child: Icon(icon, color: Colors.white54, size: 18));
    }

    return Row(
      children: [
        Icon(icon, color: Colors.white54, size: 18),
        const SizedBox(width: 10),
        Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: SizeConfig.sp(14, baseWidth: 1440),
            color: Colors.white54,
          ),
        ),
      ],
    );
  }
}
