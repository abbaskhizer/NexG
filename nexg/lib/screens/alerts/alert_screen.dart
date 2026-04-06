import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/Modal/alert_modal.dart';
import 'package:nexg/controller/alerts/alert_controller.dart';
import 'package:nexg/widgets/main_top_bar.dart';

class AlertScreen extends StatelessWidget {
  const AlertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AlertController controller = Get.put(AlertController());
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          children: [
            const MainTopBar(),
            const SizedBox(height: 22),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        'Alert Management',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: cs.onSurface,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    _RaiseAlertButton(onTap: controller.onRaiseAlert),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  'Monitor and manage active government alerts across federal and local levels.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurface.withOpacity(.45),
                    height: 1.7,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Text(
                  'Active Alerts (',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: cs.onSurface.withOpacity(.38),
                  ),
                ),
                Text(
                  '${controller.alerts.length}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: cs.onSurface.withOpacity(.6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  ')',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: cs.onSurface.withOpacity(.38),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            ...controller.alerts.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _AlertCard(
                  item: item,
                  onEdit: () => controller.onEditAlert(item),
                ),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Quick Actions',
              style: theme.textTheme.labelMedium?.copyWith(
                color: cs.onSurface.withOpacity(.35),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 12),

            GridView.builder(
              itemCount: controller.quickActions.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.18,
              ),
              itemBuilder: (context, index) {
                final item = controller.quickActions[index];
                return _QuickActionCard(
                  item: item,
                  onTap: () => controller.onQuickAction(item),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _RaiseAlertButton extends StatelessWidget {
  final VoidCallback onTap;

  const _RaiseAlertButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: cs.primary,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.add, size: 18, color: Colors.black),
              const SizedBox(width: 6),
              Text(
                'Raise Alert',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final AlertItem item;
  final VoidCallback onEdit;

  const _AlertCard({required this.item, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final isCritical = item.type == AlertType.critical;

    final borderColor = isCritical
        ? const Color(0xFF7A2F2D)
        : const Color(0xFF5D6428);

    final iconBg = isCritical
        ? const Color(0xFF3A1E1D)
        : const Color(0xFF3A4020);

    final leadingColor = isCritical ? const Color(0xFFFF5B57) : cs.primary;

    final badgeBg = isCritical
        ? const Color(0xFF4A1F1E)
        : const Color(0xFF4B5322);

    final badgeText = isCritical
        ? const Color(0xFFFF6A63)
        : const Color(0xFFE6F26A);

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: BoxDecoration(
        color: theme.cardColor.withOpacity(.78),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  size: 20,
                  color: leadingColor,
                ),
              ),
              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            item.level,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: badgeText,
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          item.time,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: cs.onSurface.withOpacity(.25),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: cs.onSurface,
                        fontWeight: FontWeight.w500,
                        height: 1.35,
                      ),
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: Color(0xFF45D9D2),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            item.location,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: const Color(0xFF45D9D2),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onEdit,
                  borderRadius: BorderRadius.circular(12),
                  child: Ink(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: cs.onSurface.withOpacity(.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: cs.onSurface.withOpacity(.45),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Location
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final QuickActionItem item;
  final VoidCallback onTap;

  const _QuickActionCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final config = _quickActionConfig(item.type, cs);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.cardColor.withOpacity(.82),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: theme.dividerColor.withOpacity(.65)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: config.bg,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(config.icon, size: 18, color: config.iconColor),
              ),
              const Spacer(),
              Text(
                item.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: cs.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurface.withOpacity(.28),
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _QuickActionVisual _quickActionConfig(QuickActionType type, ColorScheme cs) {
    switch (type) {
      case QuickActionType.critical:
        return const _QuickActionVisual(
          icon: Icons.error,
          iconColor: Color(0xFFFF5B57),
          bg: Color(0xFF3A1E1D),
        );
      case QuickActionType.edit:
        return _QuickActionVisual(
          icon: Icons.edit_outlined,
          iconColor: cs.primary,
          bg: const Color(0xFF3A4020),
        );
      case QuickActionType.history:
        return const _QuickActionVisual(
          icon: Icons.visibility_outlined,
          iconColor: Color(0xFF45D9D2),
          bg: Color(0xFF183639),
        );
      case QuickActionType.escalation:
        return _QuickActionVisual(
          icon: Icons.layers_outlined,
          iconColor: cs.primary,
          bg: const Color(0xFF3A4020),
        );
    }
  }
}

class _QuickActionVisual {
  final IconData icon;
  final Color iconColor;
  final Color bg;

  const _QuickActionVisual({
    required this.icon,
    required this.iconColor,
    required this.bg,
  });
}
