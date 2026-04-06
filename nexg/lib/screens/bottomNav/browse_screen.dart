import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/Modal/job_modal.dart';
import 'package:nexg/controller/bottomNav/browse_controller.dart';
import 'package:nexg/screens/job_detail_screen.dart';
import 'package:nexg/widgets/auth_input_field.dart';
import 'package:nexg/widgets/main_top_bar.dart';

class BrowseScreen extends StatelessWidget {
  BrowseScreen({super.key});

  final BrowseController controller = Get.put(BrowseController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const MainTopBar(),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Expanded(
                        child: AuthInputField(
                          hintText: 'Search jobs, companies...',
                          prefixIcon: Icons.search,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: theme.cardColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.cardColor),
                        ),
                        child: Image.asset(
                          'assets/search1.png',
                          height: 20,
                          width: 20,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Obx(
                    () => Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => controller.changeView('Map View'),
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      controller.selectedView.value ==
                                          'Map View'
                                      ? theme.colorScheme.primary
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'Map View',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color:
                                        controller.selectedView.value ==
                                            'Map View'
                                        ? Colors.black
                                        : null,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => controller.changeView('List View'),
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      controller.selectedView.value ==
                                          'List View'
                                      ? theme.colorScheme.primary
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'List View',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color:
                                        controller.selectedView.value ==
                                            'List View'
                                        ? Colors.black
                                        : null,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  Obx(
                    () => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: controller.filters.map((filter) {
                          final selected =
                              controller.selectedFilter.value == filter;

                          return GestureDetector(
                            onTap: () => controller.changeFilter(filter),
                            child: Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? theme.colorScheme.primary
                                    : theme.cardColor,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: selected
                                      ? theme.colorScheme.primary
                                      : theme.dividerColor,
                                ),
                              ),
                              child: Text(
                                filter,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: selected ? Colors.black : null,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Obx(
                    () => Row(
                      children: [
                        Text(
                          '${controller.jobs.length} jobs found',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.textTheme.bodySmall?.color
                                ?.withOpacity(.6),
                          ),
                        ),
                        const Spacer(),
                        PopupMenuButton<String>(
                          color: theme.cardColor,
                          onSelected: controller.changeSort,
                          itemBuilder: (context) {
                            return controller.sortOptions.map((sort) {
                              return PopupMenuItem<String>(
                                value: sort,
                                child: Text(sort),
                              );
                            }).toList();
                          },
                          child: Row(
                            children: [
                              Icon(
                                Icons.swap_vert,
                                size: 18,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                controller.selectedSort.value,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  Obx(
                    () => Column(
                      children: controller.jobs.map((job) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _jobCard(context, job),
                        );
                      }).toList(),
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

  Widget _jobCard(BuildContext context, JobModel job) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => Get.to(() => JobDetailsScreen(), arguments: job),

      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: theme.dividerColor),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: theme.scaffoldBackgroundColor,
                  ),
                  child: Icon(Icons.business, color: theme.colorScheme.primary),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              job.title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.bookmark_border,
                            size: 20,
                            color: theme.textTheme.bodySmall?.color
                                ?.withOpacity(.5),
                          ),
                        ],
                      ),

                      const SizedBox(height: 2),

                      Text(
                        job.company,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.textTheme.bodySmall?.color?.withOpacity(
                            .5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 14,
                            color: theme.textTheme.bodySmall?.color
                                ?.withOpacity(.5),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              '${job.location} · ${job.distance}',
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.textTheme.bodySmall?.color
                                    ?.withOpacity(.5),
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

            const SizedBox(height: 12),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    job.salary,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: theme.scaffoldBackgroundColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: theme.textTheme.bodySmall?.color?.withOpacity(
                          .5,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(job.tag, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),

                const Spacer(),

                if (job.badge.isEmpty)
                  Text(
                    job.timeAgo,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.textTheme.bodySmall?.color?.withOpacity(.4),
                    ),
                  ),
              ],
            ),

            if (job.badge.isNotEmpty) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      job.badge,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),

                  Text(
                    job.timeAgo,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.textTheme.bodySmall?.color?.withOpacity(.4),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
