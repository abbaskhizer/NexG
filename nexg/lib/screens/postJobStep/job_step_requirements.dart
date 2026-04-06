import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/postJobStep/job_step_requirement_controller.dart';

class JobStepRequirements extends StatelessWidget {
  JobStepRequirements({super.key});

  final JobStepRequirementsController controller = Get.put(
    JobStepRequirementsController(),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('Skills Required', theme),
          const SizedBox(height: 10),

          Obx(
            () => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: controller.selectedSkills
                  .map(
                    (skill) => _SkillTag(
                      title: skill,
                      onRemove: () => controller.removeSkill(skill),
                    ),
                  )
                  .toList(),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: controller.skillsController,
            textInputAction: TextInputAction.done,
            onSubmitted: controller.addSkill,
            decoration: InputDecoration(
              fillColor: theme.cardColor,
              hintText: 'Add skill tags...',
              hintStyle: theme.textTheme.bodyMedium?.copyWith(
                color: theme.hintColor.withOpacity(0.7),
              ),
            ),
          ),

          const SizedBox(height: 16),

          _label('Experience Level', theme),
          const SizedBox(height: 10),

          Obx(
            () => Row(
              children: controller.experienceLevels.map((level) {
                final isSelected = controller.selectedExperience.value == level;

                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: level != controller.experienceLevels.last ? 8 : 0,
                    ),
                    child: GestureDetector(
                      onTap: () => controller.selectExperience(level),
                      child: _ExperienceChip(
                        title: level,
                        selected: isSelected,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 16),

          _label('Special Requirements', theme),
          const SizedBox(height: 10),

          TextField(
            controller: controller.specialRequirementsController,
            maxLines: 4,
            decoration: InputDecoration(
              fillColor: theme.cardColor,
              hintText: 'Any additional requirements or notes...',
              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 15,
                color: theme.hintColor.withOpacity(0.7),
              ),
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
}

class _SkillTag extends StatelessWidget {
  const _SkillTag({required this.title, required this.onRemove});

  final String title;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: cs.primary.withOpacity(0.14),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: cs.primary.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: theme.textTheme.bodySmall?.copyWith(
              color: cs.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onRemove,
            child: Icon(Icons.close, size: 14, color: cs.primary),
          ),
        ],
      ),
    );
  }
}

class _ExperienceChip extends StatelessWidget {
  const _ExperienceChip({required this.title, required this.selected});

  final String title;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(vertical: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? cs.primary : theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selected ? cs.primary : theme.dividerColor),
      ),
      child: Text(
        title,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontSize: 12,
          color: selected ? cs.onPrimary : cs.onSurface.withOpacity(0.7),
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
