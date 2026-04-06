import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/bottomNav/post_job_controller.dart';
import 'package:nexg/controller/postJobStep/job_step_detail_controller.dart';
import 'package:nexg/controller/postJobStep/job_step_location_controller.dart';
import 'package:nexg/controller/postJobStep/job_step_requirement_controller.dart';
import 'package:nexg/screens/postJobStep/job_step_detail.dart';
import 'package:nexg/screens/postJobStep/job_step_location.dart';
import 'package:nexg/screens/postJobStep/job_step_requirements.dart';
import 'package:nexg/screens/postJobStep/job_step_review.dart';

class PostJobScreen extends StatelessWidget {
  PostJobScreen({super.key});

  final PostJobStepController controller = Get.put(PostJobStepController());

  final JobStepDetailController detailController = Get.put(
    JobStepDetailController(),
    permanent: true,
  );

  final JobStepRequirementsController requirementsController = Get.put(
    JobStepRequirementsController(),
    permanent: true,
  );

  final JobStepLocationController locationController = Get.put(
    JobStepLocationController(),
    permanent: true,
  );

  final List<Widget> steps = [
    JobStepDetail(),
    JobStepRequirements(),
    JobStepLocation(),
    JobStepReview(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Obx(() {
          final isLastStep = controller.currentStep.value == steps.length - 1;

          return Column(
            children: [
              _buildTopSection(context),
              Expanded(
                child: IndexedStack(
                  index: controller.currentStep.value,
                  children: steps,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Row(
                  children: [
                    if (controller.currentStep.value > 0) ...[
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: OutlinedButton(
                            onPressed: controller.previousStep,
                            style: OutlinedButton.styleFrom(
                              backgroundColor: theme.cardColor,
                              side: BorderSide(color: theme.dividerColor),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              'Back',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: controller.nextStep,
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(isLastStep ? 'Post Job' : 'Continue'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (isLastStep)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    'Save as Draft',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.hintColor.withOpacity(0.6),
                    ),
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildTopSection(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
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
                    Icons.close,
                    size: 16,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Post a Job',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              const SizedBox(width: 36),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: List.generate(controller.stepTitles.length, (index) {
              final isActive = index <= controller.currentStep.value;

              return Expanded(
                child: Column(
                  children: [
                    Container(
                      height: 3,
                      margin: EdgeInsets.only(
                        right: index == controller.stepTitles.length - 1
                            ? 0
                            : 6,
                      ),
                      decoration: BoxDecoration(
                        color: isActive ? primary : theme.cardColor,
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
                            ? primary
                            : theme.hintColor.withOpacity(0.5),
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
