import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/Modal/promote_modal.dart';
import 'package:nexg/controller/alerts/promote_controller.dart';
import 'package:nexg/widgets/main_top_bar.dart';

class PromoteScreen extends StatelessWidget {
  const PromoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PromoteController controller = Get.put(PromoteController());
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
                        'Awareness & Promotions',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: cs.onSurface,
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    _NewPosterButton(onTap: controller.onNewPoster),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  'Promote government awareness posters, schemes, and influential campaigns to the public.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurface.withOpacity(.42),
                    height: 1.7,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: List.generate(controller.stats.length, (index) {
                final stat = controller.stats[index];
                final isLast = index == controller.stats.length - 1;

                return Expanded(
                  child: Container(
                    height: 82,
                    margin: EdgeInsets.only(right: isLast ? 0 : 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: theme.dividerColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stat.title,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: cs.onSurface.withOpacity(.34),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          stat.value,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: _getStatColor(stat.type, cs),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Text(
                  'All Campaigns (',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: cs.onSurface.withOpacity(.34),
                  ),
                ),
                Text(
                  '${controller.campaigns.length}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: cs.onSurface.withOpacity(.58),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  ')',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: cs.onSurface.withOpacity(.34),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            ...controller.campaigns.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _CampaignCard(
                  item: item,
                  onEdit: () => controller.onEditCampaign(item),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatColor(PromoteStatType type, ColorScheme cs) {
    switch (type) {
      case PromoteStatType.reach:
        return cs.primary;
      case PromoteStatType.engagement:
        return const Color(0xFF45D9D2);
    }
  }
}

class _NewPosterButton extends StatelessWidget {
  final VoidCallback onTap;

  const _NewPosterButton({required this.onTap});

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
                'New Poster',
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

class _CampaignCard extends StatelessWidget {
  final PromoteCampaign item;
  final VoidCallback onEdit;

  const _CampaignCard({required this.item, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final statusVisual = _statusVisual(item.statusType, cs);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.dividerColor.withOpacity(.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 116,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF5B6424).withOpacity(.55),
                  const Color(0xFF24362F).withOpacity(.35),
                  const Color(0xFF4AAE9E).withOpacity(.45),
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2F3318).withOpacity(.9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      item.org,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 9.5,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusVisual.bg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      item.status,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: statusVisual.textColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 9.5,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(.18),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.image_outlined,
                      color: cs.primary,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _MetricText(
                      label: 'Reach',
                      value: item.reach,
                      valueColor: cs.primary,
                    ),
                    const SizedBox(width: 18),
                    _MetricText(
                      label: 'Engagement',
                      value: item.engagement,
                      valueColor: const Color(0xFF45D9D2),
                    ),
                    const Spacer(),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onEdit,
                        borderRadius: BorderRadius.circular(10),
                        child: Ink(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: cs.onSurface.withOpacity(.08),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.edit_outlined,
                                size: 14,
                                color: cs.onSurface.withOpacity(.65),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Edit',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: cs.onSurface.withOpacity(.65),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _CampaignStatusVisual _statusVisual(CampaignStatus status, ColorScheme cs) {
    switch (status) {
      case CampaignStatus.active:
        return _CampaignStatusVisual(
          bg: const Color(0xFF4B5322),
          textColor: cs.primary,
        );
      case CampaignStatus.scheduled:
        return const _CampaignStatusVisual(
          bg: Color(0xFF28494B),
          textColor: Color(0xFF69E6E1),
        );
      case CampaignStatus.draft:
        return _CampaignStatusVisual(
          bg: Colors.white.withOpacity(.08),
          textColor: Colors.white.withOpacity(.4),
        );
    }
  }
}

class _MetricText extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _MetricText({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: cs.onSurface.withOpacity(.28),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.labelMedium?.copyWith(
            color: valueColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _CampaignStatusVisual {
  final Color bg;
  final Color textColor;

  const _CampaignStatusVisual({required this.bg, required this.textColor});
}
