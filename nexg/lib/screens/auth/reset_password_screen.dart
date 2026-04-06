import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/auth/reset_password_controller.dart';
import 'package:nexg/widgets/auth_input_field.dart';
import 'package:nexg/widgets/primary_button.dart';
import 'package:nexg/widgets/otp_glow_icon.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});

  final ResetPasswordController controller = Get.put(ResetPasswordController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height - 120,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),

                        GestureDetector(
                          onTap: controller.onBack,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.arrow_back_ios_new,
                                size: 14,
                                color: Colors.white38,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Back',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white38,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 60),

                        const Center(
                          child: OtpGlowIcon(imagePath: 'assets/key.png'),
                        ),

                        const SizedBox(height: 40),

                        Center(
                          child: Text(
                            'Reset password',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        Center(
                          child: Text(
                            'Enter your email and we\'ll send a 6-digit\nverification code',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white38,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ),

                        const SizedBox(height: 34),

                        AuthInputField(
                          controller: controller.emailController,
                          hintText: 'Email address',
                          prefixIcon: Icons.mail_outline,
                          keyboardType: TextInputType.emailAddress,
                        ),

                        const SizedBox(height: 24),

                        PrimaryButton(
                          text: 'Send code',
                          onPressed: controller.onSendCode,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
