import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/postJobStep/job_step_detail_controller.dart';

class JobStepDetail extends StatelessWidget {
  JobStepDetail({super.key});

  final JobStepDetailController controller = Get.put(JobStepDetailController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('Job Title', theme),
          const SizedBox(height: 8),
          TextField(
            controller: controller.jobTitleController,
            decoration: InputDecoration(
              fillColor: theme.cardColor,
              hintText: 'e.g. Event Crew Needed',
            ),
          ),
          const SizedBox(height: 16),

          _label('Job Type', theme),
          const SizedBox(height: 8),
          Obx(
            () => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: controller.jobTypes.map((type) {
                final isSelected = controller.selectedJobType.value == type;
                return GestureDetector(
                  onTap: () => controller.selectJobType(type),
                  child: _chip(type, isSelected, theme),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          _label('Category', theme),
          const SizedBox(height: 8),
          Obx(
            () => DropdownButtonFormField<String>(
              value: controller.selectedCategory.value,
              isExpanded: true,
              decoration: InputDecoration(
                fillColor: theme.cardColor,
                hintText: 'Select category',
              ),
              dropdownColor: theme.cardColor,
              icon: const Icon(Icons.keyboard_arrow_down),
              items: controller.categories
                  .map(
                    (item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(item),
                    ),
                  )
                  .toList(),
              onChanged: controller.selectCategory,
            ),
          ),
          const SizedBox(height: 16),

          _label('Pay Rate', theme),
          const SizedBox(height: 8),
          Row(
            children: [
              SizedBox(
                width: 100,
                child: TextField(
                  controller: controller.payRateController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixText: 'RM ',
                    prefixStyle: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                    hintText: '150',
                    fillColor: theme.cardColor,
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(.5),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Obx(
                  () => DropdownButtonFormField<String>(
                    value: controller.selectedPayType.value,
                    isExpanded: true,
                    decoration: InputDecoration(fillColor: theme.cardColor),
                    dropdownColor: theme.cardColor,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: controller.payTypes
                        .map(
                          (item) => DropdownMenuItem<String>(
                            value: item,
                            child: Text(
                              item,
                              style: TextStyle(
                                color: Colors.white.withOpacity(.5),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: controller.selectPayType,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _label('Date Range', theme),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller.startDateController,
                  decoration: InputDecoration(
                    hintText: 'Start date',
                    fillColor: theme.cardColor,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: controller.endDateController,
                  decoration: InputDecoration(
                    hintText: 'End date',
                    fillColor: theme.cardColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _label('Description', theme),
          const SizedBox(height: 8),
          TextField(
            controller: controller.descriptionController,
            maxLines: 4,
            decoration: InputDecoration(
              fillColor: theme.cardColor,
              hintText: 'Describe the job requirements and expectations...',
              alignLabelWithHint: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text, ThemeData theme) {
    return Text(
      text,
      style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
    );
  }

  Widget _chip(String title, bool selected, ThemeData theme) {
    final cs = theme.colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? cs.primary : theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selected ? cs.primary : theme.dividerColor),
      ),
      child: Text(
        title,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: selected ? cs.onPrimary : cs.onSurface.withOpacity(0.7),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
