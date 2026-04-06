import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/profile/saved_job_controller.dart';

class SavedJobsScreen extends StatelessWidget {
  SavedJobsScreen({super.key});

  final controller = Get.put(SavedJobsController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.cardColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(
                          Icons.arrow_back,
                          size: 20,
                          color: Colors.white.withOpacity(.7),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('Saved Jobs', style: theme.textTheme.titleMedium),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Obx(
                    () => Text(
                      '${controller.jobs.length} jobs saved',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withOpacity(
                          .5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Obx(
                    () => Column(
                      children: controller.jobs.map((job) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _card(context, job),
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

  Widget _card(BuildContext context, Map<String, String> job) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: theme.cardColor,
                ),
                child: Center(
                  child: Text(
                    job['initial']!,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job['title']!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      job['company']!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withOpacity(
                          .5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: InkWell(
                  onTap: () {},
                  child: Image.asset(
                    'assets/saved_job.png',
                    height: 17,
                    width: 17,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.only(left: 56),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 14,
                  color: theme.textTheme.bodySmall?.color?.withOpacity(.45),
                ),
                const SizedBox(width: 4),
                Text(
                  job['location']!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(.45),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '•',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(.45),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  job['type']!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(.45),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.only(left: 56),
            child: Row(
              children: [
                Text(
                  job['salary']!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Text(
                  job['time']!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(.35),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
