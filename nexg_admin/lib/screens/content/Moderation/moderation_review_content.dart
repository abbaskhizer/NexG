import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/controller/admin_shell_controller.dart';
import 'package:nexg_admin/controller/content/moderation_content_controller.dart';
import 'package:nexg_admin/model/moderation_modal.dart';

class ModerationReviewContentScreen extends StatelessWidget {
  const ModerationReviewContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.find<ModerationContentController>();

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: theme.scaffoldBackgroundColor,
      child: Obx(() {
        final selected = controller.selectedItem;

        if (selected == null) {
          return Center(
            child: Text('No item selected', style: theme.textTheme.bodyMedium),
          );
        }

        return Row(
          children: [
            SizedBox(
              width: 390,
              child: _LeftReviewList(controller: controller),
            ),
            Container(width: 1, color: theme.dividerColor.withOpacity(.20)),
            Expanded(
              child: _RightReviewPanel(
                item: selected,
                onApprove: controller.approveSelected,
                onDecline: controller.declineSelected,
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _LeftReviewList extends StatelessWidget {
  final ModerationContentController controller;

  const _LeftReviewList({required this.controller});

  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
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
    return Container(
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(
            color: Theme.of(context).dividerColor.withOpacity(.5),
          ),
        ),
      ),
      height: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 22, 18, 22),
      child: Obx(
        () => ListView.separated(
          itemCount: controller.items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final item = controller.items[index];
            final isSelected = controller.selectedId.value == item.id;

            return _ReviewMiniCard(
              item: item,
              isSelected: isSelected,
              typeIcon: _getTypeIcon(item.type),
              onTap: () => controller.selectItem(item.id),
            );
          },
        ),
      ),
    );
  }
}

class _RightReviewPanel extends StatelessWidget {
  final ModerationItemModel item;
  final VoidCallback onApprove;
  final VoidCallback onDecline;

  const _RightReviewPanel({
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

    return Column(
      children: [
        Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 28),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: theme.dividerColor.withOpacity(.20)),
            ),
          ),
          child: Row(
            children: [
              InkWell(
                onTap: shell.closeModerationReview,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    Icons.arrow_back_rounded,
                    size: 19,
                    color: theme.iconTheme.color,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Review Post',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
            child: Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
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
                        const SizedBox(width: 10),
                        _RegionBadge(label: item.region),
                        const SizedBox(width: 10),
                        if (item.isApproved)
                          const _StatusChip(
                            label: 'approved',
                            color: Color(0xFF32D296),
                            background: Color(0xFF17382B),
                          ),
                        if (item.isDeclined)
                          const _StatusChip(
                            label: 'declined',
                            color: Color(0xFFFF6464),
                            background: Color(0xFF351919),
                          ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text(
                      item.title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8E6E2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.description,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF4C4A48),
                              fontSize: 12.5,
                              height: 1.95,
                            ),
                          ),
                          if (item.requirements.isNotEmpty) ...[
                            const SizedBox(height: 18),
                            Text(
                              'Requirements',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: const Color(0xFF2D2B29),
                                fontWeight: FontWeight.w600,
                                fontSize: 12.5,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...item.requirements.map(
                              (req) => Padding(
                                padding: const EdgeInsets.only(bottom: 9),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(top: 2),
                                      child: Icon(
                                        Icons.check_rounded,
                                        size: 15,
                                        color: Color(0xFF22C55E),
                                      ),
                                    ),
                                    const SizedBox(width: 9),
                                    Expanded(
                                      child: Text(
                                        req,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              color: const Color(0xFF4C4A48),
                                              fontSize: 11.5,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Divider(color: Colors.black.withOpacity(.08)),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 22,
                            runSpacing: 10,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.sell_outlined,
                                    size: 15,
                                    color: Color(0xFF2D2B29),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    item.category,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: const Color(0xFF4C4A48),
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.receipt_long_outlined,
                                    size: 15,
                                    color: Color(0xFF2D2B29),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    item.price,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: const Color(0xFF4C4A48),
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 15,
                      ),
                      decoration: BoxDecoration(
                        color: theme.cardColor.withOpacity(.82),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: theme.dividerColor.withOpacity(.85),
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 17,
                            backgroundColor: item.avatarColor,
                            child: Text(
                              item.avatarText,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: item.badgeColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.author,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.access_time_rounded,
                                      size: 11,
                                      color: theme.textTheme.bodySmall?.color,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Submitted ${item.time}',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(fontSize: 10.5),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Container(
          height: 82,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: theme.dividerColor.withOpacity(.5)),
            ),
          ),
          child: item.isApproved
              ? const _BottomStatusButton(
                  label: 'Approved',
                  background: Color(0xFF17382B),
                  color: Color(0xFF32D296),
                )
              : item.isDeclined
              ? const _BottomStatusButton(
                  label: 'Declined',
                  background: Color(0xFF351919),
                  color: Color(0xFFFF6464),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ActionButton(
                      label: 'Decline',
                      onTap: onDecline,
                      backgroundColor: const Color(0xFF17191F),
                      textColor: const Color(0xFFFF6464),
                      icon: Icons.close_rounded,
                    ),
                    const SizedBox(width: 10),
                    _ActionButton(
                      label: 'Approve',
                      onTap: onApprove,
                      backgroundColor: theme.colorScheme.primary,
                      textColor: Colors.black,
                      icon: Icons.check_rounded,
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _ReviewMiniCard extends StatelessWidget {
  final ModerationItemModel item;
  final bool isSelected;
  final IconData typeIcon;
  final VoidCallback onTap;

  const _ReviewMiniCard({
    required this.item,
    required this.isSelected,
    required this.typeIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color borderColor = Colors.white.withOpacity(.06);
    if (isSelected) {
      borderColor = item.isDeclined
          ? const Color(0xFF8A2B2B)
          : item.isApproved
          ? const Color(0xFF138B63)
          : theme.colorScheme.primary;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: isSelected ? 1.2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _TopBadge(
                  label: item.type,
                  color: item.badgeColor,
                  icon: typeIcon,
                ),
                const SizedBox(width: 8),
                _RegionBadge(label: item.region),
                const Spacer(),
                if (item.isApproved)
                  const _StatusChip(
                    label: 'approved',
                    color: Color(0xFF32D296),
                    background: Color(0xFF17382B),
                  ),
                if (item.isDeclined)
                  const _StatusChip(
                    label: 'declined',
                    color: Color(0xFFFF6464),
                    background: Color(0xFF351919),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 12.5,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 16),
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
                      fontSize: 10.5,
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
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 10.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 10,
                            color: theme.textTheme.bodySmall?.color,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            item.time,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 9.5,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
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
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontSize: 9,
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
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: theme.cardColor.withOpacity(.92),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.location_on_rounded,
            size: 11,
            color: theme.textTheme.bodySmall?.color,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color background;

  const _StatusChip({
    required this.label,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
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
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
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

class _BottomStatusButton extends StatelessWidget {
  final String label;
  final Color background;
  final Color color;

  const _BottomStatusButton({
    required this.label,
    required this.background,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
