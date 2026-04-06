import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/Modal/job_applicant.dart';
import 'package:nexg/controller/applicantSelection/my_job_controller.dart';
import 'package:nexg/screens/applicantSelection/my_job_detail_screen.dart';

class MyJobsScreen extends StatelessWidget {
  MyJobsScreen({super.key});

  final MyJobsController controller = Get.put(MyJobsController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.cardColor,
      appBar: AppBar(
        backgroundColor: theme.cardColor,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, size: 18),
        ),
        title: Text(
          'My Jobs',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TabSwitcher(
                  selectedIndex: controller.selectedTab.value,
                  onChanged: controller.changeTab,
                ),
                const SizedBox(height: 22),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                  child: Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          value: '${controller.activeCount}',
                          label: 'Active',
                          highlight: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          value: '${controller.closedCount}',
                          label: 'Closed',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: controller.selectedTab.value == 0
                      ? ListView.separated(
                          itemCount: controller.postedJobs.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 14),
                          itemBuilder: (_, index) {
                            final job = controller.postedJobs[index];
                            return _JobCard(job: job);
                          },
                        )
                      : Center(
                          child: Text(
                            'No drafts available',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.textTheme.bodyMedium!.color!
                                  .withOpacity(0.6),
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TabSwitcher extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onChanged;

  const _TabSwitcher({required this.selectedIndex, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _TabButton(
          title: 'Posted',
          selected: selectedIndex == 0,
          onTap: () => onChanged(0),
        ),

        const SizedBox(width: 8),

        _TabButton(
          title: 'Drafts',
          selected: selectedIndex == 1,
          onTap: () => onChanged(1),
        ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primary
              : theme.scaffoldBackgroundColor,

          borderRadius: BorderRadius.circular(24),

          border: Border.all(color: theme.dividerColor),
        ),
        child: Text(
          title,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: selected
                ? Colors.black
                : theme.textTheme.bodySmall!.color!.withOpacity(0.6),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final bool highlight;

  const _StatCard({
    required this.value,
    required this.label,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 86,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: highlight
                    ? theme.colorScheme.primary
                    : theme.textTheme.bodyLarge!.color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.textTheme.bodySmall!.color!.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _JobCard extends StatelessWidget {
  final JobApplicant job;

  const _JobCard({required this.job});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool active = !job.isClosed;

    return InkWell(
      onTap: () => Get.to(MyJobDetailsScreen()),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    job.title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                _StatusBadge(text: job.status, active: active),
                const SizedBox(width: 8),
                _JobMenuButton(job: job),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 15,
                  color: theme.textTheme.bodySmall?.color,
                ),
                const SizedBox(width: 4),
                Text(job.location, style: theme.textTheme.bodySmall),
                const SizedBox(width: 8),
                Text('•', style: theme.textTheme.bodySmall),
                const SizedBox(width: 8),
                Text(job.workType, style: theme.textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              job.salary,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _InfoItem(
                  icon: Icons.people_outline,
                  text: '${job.applicants} applicants',
                ),
                const SizedBox(width: 14),
                _InfoItem(
                  icon: Icons.remove_red_eye_outlined,
                  text: '${job.views} views',
                ),
                const Spacer(),
                _InfoItem(icon: Icons.access_time, text: job.postedAgo),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _JobMenuButton extends StatelessWidget {
  final JobApplicant job;

  const _JobMenuButton({required this.job});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PopupMenuButton<String>(
      onSelected: (value) {
        if (value == 'edit') {
          Get.snackbar(
            'Edit Job',
            'Edit tapped for ${job.title}',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: theme.colorScheme.surface,
            colorText: theme.textTheme.bodyMedium?.color,
            margin: const EdgeInsets.all(12),
          );
        } else if (value == 'delete') {
          Get.defaultDialog(
            title: 'Delete Job',
            titleStyle: theme.textTheme.titleMedium,
            middleText: 'Are you sure you want to delete ${job.title}?',
            middleTextStyle: theme.textTheme.bodyMedium,
            backgroundColor: theme.colorScheme.surface,
            textCancel: 'Cancel',
            textConfirm: 'Delete',
            cancelTextColor: theme.textTheme.bodyMedium?.color,
            confirmTextColor: Colors.white,
            buttonColor: Colors.red,
            onConfirm: () {
              Get.back();
              Get.snackbar(
                'Deleted',
                '${job.title} deleted',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: theme.colorScheme.surface,
                colorText: theme.textTheme.bodyMedium?.color,
                margin: const EdgeInsets.all(12),
              );
            },
          );
        }
      },
      color: theme.colorScheme.surface,
      elevation: 8,
      offset: const Offset(0, 42),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      itemBuilder: (context) => [
        PopupMenuItem<String>(
          value: 'edit',
          child: Row(
            children: [
              Icon(
                Icons.edit_outlined,
                size: 18,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 10),
              Text('Edit Job', style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'delete',
          child: Row(
            children: [
              const Icon(Icons.delete_outline, size: 18, color: Colors.red),
              const SizedBox(width: 10),
              Text(
                'Delete Job',
                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.red),
              ),
            ],
          ),
        ),
      ],
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(
          Icons.more_vert,
          size: 18,
          color: theme.textTheme.bodySmall?.color,
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String text;
  final bool active;

  const _StatusBadge({required this.text, required this.active});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: active ? Colors.green.withOpacity(0.3) : theme.dividerColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w500,
          color: active
              ? theme.colorScheme.primary
              : theme.textTheme.bodySmall!.color,
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(
          icon,
          size: 15,
          color: theme.textTheme.bodySmall!.color!.withOpacity(0.6),
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.textTheme.bodySmall!.color!.withOpacity(0.6),
          ),
        ),
      ],
    );
  }
}
