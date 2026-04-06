import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/profileSetup/steps/step_skills_controller.dart';

class StepSkills extends StatelessWidget {
  StepSkills({super.key});

  final StepSkillsController controller = Get.put(StepSkillsController());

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
          _topCard(context),
          const SizedBox(height: 18),

          _sectionTitle(context, 'Events & Hospitality'),
          const SizedBox(height: 10),
          _chipWrap(
            context,
            items: controller.eventSkills,
            isSelected: controller.isSkillSelected,
            onTap: controller.toggleSkill,
          ),

          const SizedBox(height: 18),

          _sectionTitle(context, 'Logistics & Manual'),
          const SizedBox(height: 10),
          _chipWrap(
            context,
            items: controller.logisticsSkills,
            isSelected: controller.isSkillSelected,
            onTap: controller.toggleSkill,
          ),

          const SizedBox(height: 18),

          _sectionTitle(context, 'Home Services'),
          const SizedBox(height: 10),
          _chipWrap(
            context,
            items: controller.homeServices,
            isSelected: controller.isSkillSelected,
            onTap: controller.toggleSkill,
          ),

          const SizedBox(height: 18),

          _sectionTitle(context, 'Admin & Office'),
          const SizedBox(height: 10),
          _chipWrap(
            context,
            items: controller.adminOffice,
            isSelected: controller.isSkillSelected,
            onTap: controller.toggleSkill,
          ),

          const SizedBox(height: 18),

          _sectionTitle(context, 'Preferred Job Types'),
          const SizedBox(height: 10),
          _chipWrap(
            context,
            items: controller.preferredJobTypes,
            isSelected: controller.isJobTypeSelected,
            onTap: controller.toggleJobType,
          ),

          const SizedBox(height: 18),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: primary.withOpacity(0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.shield_outlined, color: primary, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'District Matching',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: textTheme.bodyMedium?.color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: textTheme.bodySmall?.copyWith(
                      color: textTheme.bodySmall?.color?.withOpacity(0.60),
                      height: 1.55,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Your profile will be filled under\u00A0',
                      ),
                      TextSpan(
                        text: 'Bukit Bintang',
                        style: textTheme.bodySmall?.copyWith(
                          color: primary,
                          fontWeight: FontWeight.w600,
                          height: 1.55,
                        ),
                      ),
                      const TextSpan(text: ', '),
                      TextSpan(
                        text: 'Kuala Lumpur',
                        style: textTheme.bodySmall?.copyWith(
                          color: primary,
                          fontWeight: FontWeight.w600,
                          height: 1.55,
                        ),
                      ),
                      const TextSpan(
                        text:
                            '. Employers in your area will see you first. You will receive priority notifications for jobs near you and local authority updates.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 90),
        ],
      ),
    );
  }

  Widget _topCard(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/skills.png', height: 20, width: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Skills & Job Preferences',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),

                RichText(
                  text: TextSpan(
                    style: textTheme.bodySmall?.copyWith(
                      color: theme.textTheme.bodySmall?.color?.withOpacity(0.6),
                      height: 1.5,
                      fontSize: 9,
                    ),
                    children: [
                      const TextSpan(
                        text: 'System will match you to jobs in\u00A0\u00A0  ',
                      ),

                      TextSpan(
                        text: 'Bukit Bintang in\u00A0\u00A0',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const TextSpan(text: ' based on your skills'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
    );
  }

  Widget _chipWrap(
    BuildContext context, {
    required List<String> items,
    required bool Function(String) isSelected,
    required void Function(String) onTap,
  }) {
    return Obx(
      () => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: items.map((item) {
          final selected = isSelected(item);
          return _SkillChip(
            title: item,
            selected: selected,
            onTap: () => onTap(item),
          );
        }).toList(),
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _SkillChip({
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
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
