import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/Modal/feed_modal.dart';
import 'package:nexg/controller/alerts/feed_controller.dart';
import 'package:nexg/widgets/main_top_bar.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FeedController controller = Get.put(FeedController());
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Obx(
          () => ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            children: [
              const MainTopBar(),
              const SizedBox(height: 16),

              Row(
                children: List.generate(controller.stats.length, (index) {
                  final stat = controller.stats[index];

                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.only(
                        right: index == controller.stats.length - 1 ? 0 : 10,
                      ),
                      padding: const EdgeInsets.all(12),
                      height: 95,
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: theme.dividerColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _buildStatLeading(stat.type, cs),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  stat.title,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: cs.onSurface.withOpacity(.4),
                                  ),
                                ),
                              ),
                            ],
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

              const SizedBox(height: 16),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(controller.filters.length, (index) {
                    final isSelected =
                        controller.selectedFilterIndex.value == index;

                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: () => controller.changeFilter(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutCubic,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? cs.primary : theme.cardColor,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: isSelected
                                  ? cs.primary
                                  : theme.dividerColor,
                            ),
                          ),
                          child: Text(
                            controller.filters[index],
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: isSelected
                                  ? Colors.black
                                  : cs.onSurface.withOpacity(.5),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 16),

              ...List.generate(controller.updates.length, (index) {
                final item = controller.updates[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                  decoration: BoxDecoration(
                    color: theme.cardColor.withOpacity(0.78),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: item.isAlert
                          ? const Color(0xFF6A2C2C)
                          : theme.dividerColor.withOpacity(0.65),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: item.isAlert
                                  ? const Color(0xFF2A1717)
                                  : const Color(0xFF2D321A),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: _buildCardIcon(item, cs),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                Text(
                                  item.org,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: cs.primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 3,
                                  height: 3,
                                  decoration: BoxDecoration(
                                    color: cs.onSurface.withOpacity(.25),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    item.tag,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: item.isAlert
                                              ? const Color(0xFFFF7A73)
                                              : _getTagColor(item.tag, cs),
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                  ),
                                ),
                              ],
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

                      const SizedBox(height: 14),

                      Text(
                        item.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                          height: 1.25,
                          color: cs.onSurface,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        item.subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: cs.onSurface.withOpacity(.52),
                          height: 1.75,
                          fontSize: 12.5,
                        ),
                      ),

                      const SizedBox(height: 14),

                      Row(
                        children: [
                          const Icon(
                            Icons.public,
                            size: 14,
                            color: Color(0xFF45D9D2),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              item.source,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: const Color(0xFF45D9D2),
                                fontWeight: FontWeight.w500,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          Text(
                            'View Details',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: cs.onSurface.withOpacity(.22),
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 16,
                            color: cs.onSurface.withOpacity(.22),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatLeading(FeedStatType type, ColorScheme cs) {
    switch (type) {
      case FeedStatType.alert:
        return const Icon(
          Icons.warning_amber_rounded,
          size: 16,
          color: Colors.redAccent,
        );
      case FeedStatType.campaign:
        return Icon(Icons.campaign_outlined, size: 16, color: cs.primary);
      case FeedStatType.reach:
        return const Icon(
          Icons.groups_2_outlined,
          size: 16,
          color: Colors.cyanAccent,
        );
    }
  }

  Widget _buildCardIcon(FeedUpdate item, ColorScheme cs) {
    IconData icon;
    Color color;

    if (item.isAlert) {
      icon = Icons.warning_amber_rounded;
      color = const Color(0xFFFF5C57);
    } else {
      switch (item.tag.toLowerCase()) {
        case 'campaign':
          icon = Icons.campaign_outlined;
          color = cs.primary;
          break;
        case 'policy update':
          icon = Icons.description_outlined;
          color = const Color(0xFF89D79D);
          break;
        case 'scheme':
          icon = Icons.bolt_rounded;
          color = const Color(0xFF5EE6E1);
          break;
        default:
          icon = Icons.info_outline_rounded;
          color = cs.primary;
      }
    }

    return Icon(icon, size: 14, color: color);
  }

  Color _getTagColor(String tag, ColorScheme cs) {
    switch (tag.toLowerCase()) {
      case 'campaign':
        return cs.primary;
      case 'policy update':
        return const Color(0xFF89D79D);
      case 'scheme':
        return const Color(0xFF5EE6E1);
      default:
        return cs.primary.withOpacity(.85);
    }
  }

  Color _getStatColor(FeedStatType type, ColorScheme cs) {
    switch (type) {
      case FeedStatType.alert:
        return Colors.redAccent;
      case FeedStatType.campaign:
        return cs.primary;
      case FeedStatType.reach:
        return Colors.cyanAccent;
    }
  }
}
