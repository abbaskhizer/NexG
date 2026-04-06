import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/auth/create_new_password_controller.dart';
import 'package:nexg/widgets/auth_input_field.dart';
import 'package:nexg/widgets/primary_button.dart';

class CreateNewPasswordScreen extends StatelessWidget {
  CreateNewPasswordScreen({super.key});

  final CreateNewPasswordController controller = Get.put(
    CreateNewPasswordController(),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GetBuilder<CreateNewPasswordController>(
      builder: (_) {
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

                            const SizedBox(height: 56),

                            RichText(
                              text: TextSpan(
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w400,
                                  height: 1.3,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Create new ',
                                    style: theme.textTheme.headlineSmall
                                        ?.copyWith(
                                          color: Colors.white,
                                          fontSize: 30,
                                          fontWeight: FontWeight.w400,
                                        ),
                                  ),
                                  TextSpan(
                                    text: 'password',
                                    style: theme.textTheme.headlineSmall
                                        ?.copyWith(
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
                              'Your new password must be different from previously used passwords',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white38,
                                fontSize: 11,
                                height: 1.5,
                              ),
                            ),

                            const SizedBox(height: 34),

                            AuthInputField(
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

                            const SizedBox(height: 14),

                            AuthInputField(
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

                            const SizedBox(height: 18),

                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 18,
                              ),
                              decoration: BoxDecoration(
                                color: theme.cardColor,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: theme.dividerColor,
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Password must contain',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white54,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  _RequirementItem(
                                    text: 'At least 8 characters',
                                    isValid: controller.hasMinLength.value,
                                  ),
                                  const SizedBox(height: 12),
                                  _RequirementItem(
                                    text: 'One uppercase letter',
                                    isValid: controller.hasUppercase.value,
                                  ),
                                  const SizedBox(height: 12),
                                  _RequirementItem(
                                    text: 'One number',
                                    isValid: controller.hasNumber.value,
                                  ),
                                  const SizedBox(height: 12),
                                  _RequirementItem(
                                    text: 'One special character',
                                    isValid:
                                        controller.hasSpecialCharacter.value,
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 32),

                            PrimaryButton(
                              text: 'Reset Password',
                              onPressed: controller.onResetPassword,
                              isEnabled: controller.isFormValid,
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
      },
    );
  }
}

class _RequirementItem extends StatelessWidget {
  final String text;
  final bool isValid;

  const _RequirementItem({required this.text, required this.isValid});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isValid
                ? theme.colorScheme.primary.withOpacity(0.15)
                : Colors.white10,
            border: Border.all(
              color: isValid ? theme.colorScheme.primary : Colors.white24,
              width: 1,
            ),
          ),
          child: Center(
            child: Icon(
              isValid ? Icons.check : Icons.close,
              size: 11,
              color: isValid ? theme.colorScheme.primary : Colors.white38,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: theme.textTheme.bodySmall?.copyWith(
            color: isValid ? Colors.white70 : Colors.white38,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
