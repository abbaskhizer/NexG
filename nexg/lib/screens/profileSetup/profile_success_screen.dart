import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/profileSetup/profile_success_controller.dart';
import 'package:nexg/widgets/primary_button.dart';

class SuccessScreen extends StatelessWidget {
  SuccessScreen({super.key});

  final SuccessController controller = Get.put(SuccessController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 36),

              Expanded(
                flex: 5,
                child: Center(
                  child: Image.asset(
                    height: 200,
                    width: 200,
                    'assets/success_screen.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Text(
                "You're all set !",
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Your profile is ready. Let’s explore!",
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: textTheme.bodyMedium?.color?.withOpacity(0.40),
                ),
              ),

              const SizedBox(height: 42),

              const _StatusItem(text: 'Matching your interests'),
              const SizedBox(height: 18),
              const _StatusItem(text: 'Finding nearby opportunities'),
              const SizedBox(height: 18),
              const _StatusItem(text: 'Connecting to local councils'),
              const SizedBox(height: 18),
              const _StatusItem(text: 'Preparing your dashboard'),

              const Spacer(),
              PrimaryButton(
                onPressed: controller.onExploreNow,

                text: 'Explore Now',
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusItem extends StatelessWidget {
  final String text;

  const _StatusItem({required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Row(
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: primary.withOpacity(0.20),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check, size: 14, color: primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.70),
            ),
          ),
        ),
      ],
    );
  }
}
