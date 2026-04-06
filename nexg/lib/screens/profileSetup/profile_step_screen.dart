import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/profileSetup/profile_step_controller.dart';
import 'package:nexg/screens/profileSetup/steps/step_certification.dart';
import 'package:nexg/screens/profileSetup/steps/step_education.dart';
import 'package:nexg/screens/profileSetup/steps/step_personal.dart';
import 'package:nexg/screens/profileSetup/steps/step_skills.dart';
import 'package:nexg/widgets/primary_button.dart';

class ProfileSetupScreen extends StatelessWidget {
  ProfileSetupScreen({super.key});

  final ProfileStepController controller = Get.put(ProfileStepController());

  final List<Widget> steps = [
    StepPersonal(),
    StepEducation(),
    StepCertification(),
    StepSkills(),
  ];
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Obx(
          () => Column(
            children: [
              _buildTopSection(context),

              Expanded(child: steps[controller.currentStep.value]),

              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 20,
                  vertical: 5,
                ),
                child: PrimaryButton(
                  text: controller.currentStep.value == 3
                      ? 'Complete Profile'
                      : 'Continue',
                  onPressed: controller.nextStep,
                ),
              ),
              SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  'Step ${controller.currentStep.value + 1} of 4',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.22),
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopSection(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: theme.cardColor,
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: controller.previousStep,
                  icon: Icon(
                    Icons.arrow_back,
                    size: 16,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Profile Setup',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(36, 24),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Skip',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.38),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(controller.stepTitles.length, (index) {
              final isActive = index <= controller.currentStep.value;

              return Expanded(
                child: Column(
                  children: [
                    /// Progress Line
                    Container(
                      height: 4,
                      margin: EdgeInsets.only(
                        right: index == controller.stepTitles.length - 1
                            ? 0
                            : 6,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? primary
                            : Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      controller.stepTitles[index],
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: isActive
                            ? primary // ✅ current + previous
                            : Colors.white.withOpacity(0.28), // future
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class SelectChip extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const SelectChip({
    super.key,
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
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? primary
              : theme.colorScheme.surface.withOpacity(0.75),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? primary : Colors.white.withOpacity(0.12),
          ),
        ),
        child: Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: selected ? Colors.black : Colors.white70,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
