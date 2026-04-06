import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/screens/home_screen.dart';
import 'package:nexg/widgets/primary_button.dart';

class JobAppliedSuccessScreen extends StatelessWidget {
  const JobAppliedSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 100),

            Image.asset('assets/job_success.png', height: 230, width: 230),
            const SizedBox(height: 40),

            Text(
              'Job Applied successfully!',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 100),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: PrimaryButton(
                text: 'Home',
                onPressed: () => Get.to(HomeScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
