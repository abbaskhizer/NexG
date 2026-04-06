import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/postJobStep/job_step_detail_controller.dart';
import 'package:nexg/controller/postJobStep/job_step_location_controller.dart';

class JobStepReview extends StatelessWidget {
  JobStepReview({super.key});

  final JobStepDetailController detailController =
      Get.find<JobStepDetailController>();
  final JobStepLocationController locationController =
      Get.find<JobStepLocationController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Obx(() {
        detailController.refreshData.value;

        final jobTitle = detailController.jobTitleController.text.trim().isEmpty
            ? 'Event Crew Needed'
            : detailController.jobTitleController.text.trim();

        final companyName =
            detailController.selectedCategory.value ?? 'Your Company';

        final jobType = detailController.selectedJobType.value;

        final payRate = detailController.payRateController.text.trim().isEmpty
            ? '150'
            : detailController.payRateController.text.trim();

        final payType = detailController.selectedPayType.value;

        final location = locationController.address.value.trim().isEmpty
            ? locationController.detectedLocation
            : locationController.address.value.trim();

        final radius = '${locationController.radius.value.toInt()} km';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Preview how your job will appear:',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.hintColor.withOpacity(0.75),
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: cs.primary.withOpacity(0.35)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: cs.onSurface.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.business, color: cs.primary, size: 20),
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          jobTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          companyName,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.hintColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: theme.hintColor,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                location,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.hintColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _Tag(title: 'RM$payRate/$payType', active: true),
                            _Tag(title: jobType, active: false),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: theme.dividerColor),
              ),
              child: Column(
                children: [
                  _InfoRow(label: 'Job Type', value: jobType),
                  const SizedBox(height: 10),
                  _InfoRow(label: 'Pay Rate', value: 'RM$payRate/$payType'),
                  const SizedBox(height: 10),
                  _InfoRow(label: 'Location', value: location),
                  const SizedBox(height: 10),
                  _InfoRow(label: 'Radius', value: radius),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.hintColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodySmall?.copyWith(
            color: cs.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.title, required this.active});

  final String title;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: active ? cs.primary : theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: active ? cs.primary : theme.dividerColor),
      ),
      child: Text(
        title,
        style: theme.textTheme.bodySmall?.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: active ? cs.onPrimary : cs.onSurface.withOpacity(0.7),
        ),
      ),
    );
  }
}
