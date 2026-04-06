import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nexg/controller/auth/signup_controller.dart';
import 'package:nexg/widgets/auth_input_field.dart';
import 'package:nexg/widgets/auth_social_button.dart';
import 'package:nexg/widgets/primary_button.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final SignupController controller = Get.put(SignupController());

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
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: Colors.white38,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        RichText(
                          text: TextSpan(
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w400,
                              height: 1.3,
                            ),
                            children: [
                              TextSpan(
                                text: 'Create your ',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: 'account',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 18),

                        Text(
                          'Join thousands of creators',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white38,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 22),

                        SocialButton(
                          text: 'Sign up with Google',
                          image: 'assets/google.png',
                          onTap: controller.onGoogleSignup,
                        ),

                        const SizedBox(height: 24),

                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 1,
                                color: theme.dividerColor,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              child: Text(
                                'or',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white38,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 1,
                                color: theme.dividerColor,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        AuthInputField(
                          controller: controller.fullNameController,
                          hintText: 'Full name',
                          prefixIcon: Icons.person_outline,
                          keyboardType: TextInputType.name,
                        ),

                        const SizedBox(height: 14),

                        AuthInputField(
                          controller: controller.emailController,
                          hintText: 'Email address',
                          prefixIcon: Icons.mail_outline,
                          keyboardType: TextInputType.emailAddress,
                        ),

                        const SizedBox(height: 14),

                        Obx(
                          () => AuthInputField(
                            controller: controller.passwordController,
                            hintText: 'Password',
                            prefixIcon: Icons.lock_outline,
                            obscureText: controller.isPasswordHidden.value,
                            suffixIcon: IconButton(
                              onPressed: controller.togglePasswordVisibility,
                              icon: Icon(
                                controller.isPasswordHidden.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: Colors.white54,
                                size: 20,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        Obx(
                          () => AuthInputField(
                            controller: controller.confirmPasswordController,
                            hintText: 'Confirm Password',
                            prefixIcon: Icons.lock_outline,
                            obscureText:
                                controller.isConfirmPasswordHidden.value,
                            suffixIcon: IconButton(
                              onPressed:
                                  controller.toggleConfirmPasswordVisibility,
                              icon: Icon(
                                controller.isConfirmPasswordHidden.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: Colors.white54,
                                size: 20,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        Obx(
                          () => Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 22,
                                height: 22,
                                child: Checkbox(
                                  value: controller.isTermsAccepted.value,
                                  onChanged: controller.toggleTerms,
                                  activeColor: theme.colorScheme.primary,
                                  checkColor: Colors.black,
                                  side: BorderSide(
                                    color: Colors.white24,
                                    width: 1.3,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Wrap(
                                  children: [
                                    Text(
                                      'I agree to the ',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: Colors.white38,
                                            fontSize: 13,
                                          ),
                                    ),
                                    Text(
                                      'Terms & Privacy Policy',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: theme.colorScheme.primary,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 26),

                        PrimaryButton(
                          text: 'Get started',
                          onPressed: controller.onGetStarted,
                        ),

                        const SizedBox(height: 22),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already a member? ',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white38,
                                fontSize: 14,
                              ),
                            ),
                            GestureDetector(
                              onTap: controller.onSignIn,
                              child: Text(
                                'Sign in',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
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
