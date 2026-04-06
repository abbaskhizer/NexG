import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/profileSetup/steps/step_education_controller.dart';
import 'package:nexg/widgets/auth_input_field.dart';

class StepEducation extends StatelessWidget {
  StepEducation({super.key});

  final StepEducationController controller = Get.put(StepEducationController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final textTheme = theme.textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.school_outlined, color: primary, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Education Background',
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'This helps match you with appropriate jobs in your district',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.35),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          Text(
            'Highest Education Level',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),

          Obx(
            () => Wrap(
              spacing: 10,
              runSpacing: 10,
              children: controller.educationList.map((item) {
                final selected = controller.selectedEducation.value == item;
                return _ChoiceChipBox(
                  title: item,
                  selected: selected,
                  onTap: () => controller.setEducation(item),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            'Institution Name',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          AuthInputField(
            hintText: controller.institutionController.text,
            prefixIcon: Icons.business_outlined,
          ),

          const SizedBox(height: 18),

          Text(
            'Field of Study',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Obx(
            () => InkWell(
              onTap: () => _showFieldSheet(context),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 17,
                ),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.12)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        controller.selectedField.value,
                        style: textTheme.bodyMedium,
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white.withOpacity(0.35),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            'Year Completed',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          AuthInputField(
            hintText: controller.yearController.text,
            prefixIcon: Icons.calendar_today_outlined,
          ),

          const SizedBox(height: 18),

          Text(
            'Work Experience',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),

          Obx(
            () => Wrap(
              spacing: 10,
              runSpacing: 10,
              children: controller.experienceList.map((item) {
                final selected = controller.selectedExperience.value == item;
                return _ChoiceChipBox(
                  title: item,
                  selected: selected,
                  onTap: () => controller.setExperience(item),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 90),
        ],
      ),
    );
  }

  void _showFieldSheet(BuildContext context) {
    final fields = [
      'Science Stream',
      'Arts Stream',
      'Business Studies',
      'Engineering',
      'Computer Science',
      'Hospitality',
    ];

    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Select Field of Study',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ...fields.map(
                  (field) => Obx(
                    () => ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(field),
                      trailing: controller.selectedField.value == field
                          ? Icon(
                              Icons.check_circle,
                              color: Theme.of(context).colorScheme.primary,
                            )
                          : const SizedBox.shrink(),
                      onTap: () {
                        controller.setField(field);
                        Get.back();
                      },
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

class _ChoiceChipBox extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _ChoiceChipBox({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        decoration: BoxDecoration(
          color: selected ? primary : theme.cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? primary : Colors.white.withOpacity(0.14),
          ),
        ),
        child: Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: selected ? Colors.black : Colors.white.withOpacity(0.65),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
