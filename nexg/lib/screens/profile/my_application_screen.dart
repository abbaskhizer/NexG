import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/profile/my_application_controller.dart';

class MyApplicationsScreen extends StatelessWidget {
  MyApplicationsScreen({super.key});

  final controller = Get.put(MyApplicationsController());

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
                        icon: const Icon(Icons.arrow_back),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'My Applications',
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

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
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? theme.colorScheme.primary
                                    : theme.scaffoldBackgroundColor,
                                borderRadius: BorderRadius.circular(20),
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

                  const SizedBox(height: 20),

                  Obx(
                    () => Column(
                      children: controller.filteredList.map((job) {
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

    Color bgColor;
    Color textColor;

    switch (job['status']) {
      case 'Interview':
        bgColor = Colors.blue.withOpacity(.2);
        textColor = Colors.blue;
        break;
      case 'Pending':
        bgColor = Colors.orange.withOpacity(.2);
        textColor = Colors.orange;
        break;
      case 'Accepted':
        bgColor = Colors.green.withOpacity(.2);
        textColor = Colors.green;
        break;
      case 'Rejected':
        bgColor = Colors.red.withOpacity(.2);
        textColor = Colors.red;
        break;
      default:
        bgColor = theme.cardColor;
        textColor = Colors.white;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: theme.cardColor,
            ),
            child: Center(
              child: Text(job['title']![0], style: theme.textTheme.titleMedium),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(job['title']!, style: theme.textTheme.bodyMedium),
                Text(
                  job['company']!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(.6),
                  ),
                ),
                Text(
                  job['time']!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(.4),
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              job['status']!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
