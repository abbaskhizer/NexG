import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/controller/admin_shell_controller.dart';
import 'package:nexg_admin/controller/content/moderation_content_controller.dart';
import 'package:nexg_admin/model/moderation_modal.dart';

class ModerationContentScreen extends StatelessWidget {
  const ModerationContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ModerationContentController());

    return Align(
      alignment: Alignment.topLeft,
      child: SingleChildScrollView(
        child: Obx(() {
          final items = controller.pendingItems;

          return Wrap(
            spacing: 16,
            runSpacing: 16,
            children: items
                .map(
                  (item) => SizedBox(
                    width: 700,
                    child: _ModerationCard(
                      item: item,
                      onApprove: () => controller.approveItem(item.id),
                      onDecline: () => controller.declineItem(item.id),
                    ),
                  ),
                )
                .toList(),
          );
        }),
      ),
    );
  }
}

class _ModerationCard extends StatelessWidget {
  final ModerationItemModel item;
  final VoidCallback onApprove;
  final VoidCallback onDecline;

  const _ModerationCard({
    required this.item,
    required this.onApprove,
    required this.onDecline,
  });

  IconData get _typeIcon {
    switch (item.type.toLowerCase()) {
      case 'event':
        return Icons.event_outlined;
      case 'advertisement':
        return Icons.campaign_outlined;
      default:
        return Icons.work_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shell = Get.find<AdminShellController>();
    final controller = Get.find<ModerationContentController>();

    return InkWell(
      onTap: () {
        controller.selectItem(item.id);
        shell.openModerationReview();
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(.04)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _TopBadge(
                  label: item.type,
                  color: item.badgeColor,
                  icon: _typeIcon,
                ),
                const SizedBox(width: 8),
                _RegionBadge(label: item.region),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              item.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: item.avatarColor,
                  child: Text(
                    item.avatarText,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: item.badgeColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time_rounded,
                            size: 12,
                            color: Colors.white38,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            item.time,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white38,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _ActionButton(
                  label: 'Decline',
                  onTap: onDecline,
                  backgroundColor: const Color(0xFF343844),
                  textColor: Colors.white54,
                  icon: Icons.close_rounded,
                ),
                const SizedBox(width: 8),
                _ActionButton(
                  label: 'Approve',
                  onTap: onApprove,
                  backgroundColor: theme.colorScheme.primary,
                  textColor: Colors.black,
                  icon: Icons.check_rounded,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBadge extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;

  const _TopBadge({
    required this.label,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _RegionBadge extends StatelessWidget {
  final String label;

  const _RegionBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF2E3340),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.location_on_rounded,
            size: 12,
            color: Colors.white38,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white54,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color textColor;
  final IconData icon;

  const _ActionButton({
    required this.label,
    required this.onTap,
    required this.backgroundColor,
    required this.textColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: textColor),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
