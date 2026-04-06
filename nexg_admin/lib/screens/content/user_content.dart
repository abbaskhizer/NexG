import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/controller/content/user_content_controller.dart';
import 'package:nexg_admin/model/user_modal.dart';

class UsersContentScreen extends StatelessWidget {
  const UsersContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final UsersController controller = Get.put(UsersController());

    return Align(
      alignment: AlignmentGeometry.topCenter,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 200, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// STATIC TOP CONTENT
              Text(
                'Users',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Manage all registered users',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white38,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 24),

              /// ONLY FILTER BAR REACTIVE
              Obx(
                () => Row(
                  children: [
                    _TabChip(
                      label: 'All',
                      selected: controller.selectedTab.value == 'All',
                      onTap: () => controller.changeTab('All'),
                    ),
                    const SizedBox(width: 10),
                    _TabChip(
                      label: 'New',
                      selected: controller.selectedTab.value == 'New',
                      onTap: () => controller.changeTab('New'),
                    ),
                    const Spacer(),
                    Container(
                      height: 36,
                      width: 36,
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.tune_rounded,
                        size: 18,
                        color: theme.iconTheme.color,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              /// STATIC TABLE HEADER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: const [
                    Expanded(flex: 4, child: _HeaderText(label: 'User')),
                    Expanded(flex: 1, child: _HeaderText(label: 'Role')),
                    Expanded(flex: 1, child: _HeaderText(label: 'Location')),
                    Expanded(flex: 1, child: _HeaderText(label: 'Status')),
                    Expanded(
                      flex: 1,
                      child: _HeaderText(label: 'Subscription'),
                    ),
                    SizedBox(width: 26),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              /// ONLY LIST REACTIVE
              Obx(() {
                final users = controller.filteredUsers;

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: users.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    return _UserTile(item: users[index]);
                  },
                );
              }),

              const SizedBox(height: 18),

              /// ONLY FOOTER REACTIVE
              Obx(() {
                final users = controller.filteredUsers;

                return Row(
                  children: [
                    Text(
                      'Showing ${users.length} Users',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white30,
                        fontSize: 11,
                      ),
                    ),
                    const Spacer(),
                    _LegendDot(
                      color: theme.colorScheme.primary,
                      label: 'Active (${controller.activeCount})',
                    ),
                    const SizedBox(width: 14),
                    _LegendDot(
                      color: Colors.white24,
                      label: 'Inactive (${controller.inactiveCount})',
                    ),
                    const SizedBox(width: 18),
                    Text(
                      'Load more',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ],
                );
              }),

              const SizedBox(height: 28),

              /// STATIC FAB
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.add, color: theme.colorScheme.onPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderText extends StatelessWidget {
  final String label;

  const _HeaderText({required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      label,
      style: theme.textTheme.bodySmall?.copyWith(
        color: Colors.white38,
        fontSize: 11,
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? theme.colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? theme.colorScheme.primary : Colors.white12,
          ),
        ),
        child: Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: selected ? Colors.black : Colors.white54,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _UserTile extends StatelessWidget {
  final UserRowData item;

  const _UserTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(.03)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: theme.scaffoldBackgroundColor,
                      child: Text(
                        item.initials,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Positioned(
                      right: -1,
                      bottom: -1,
                      child: Container(
                        height: 8,
                        width: 8,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              item.role,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.white38,
                fontSize: 11,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              item.location,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.white38,
                fontSize: 11,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              item.status,
              style: theme.textTheme.bodySmall?.copyWith(
                color: item.isActive
                    ? theme.colorScheme.primary
                    : Colors.white38,
                fontWeight: FontWeight.w700,
                fontSize: 11,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              item.subscription,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.white38,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: Colors.white24,
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          height: 7,
          width: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: Colors.white38,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
