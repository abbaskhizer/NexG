import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/auth/otp_controller.dart';
import 'package:nexg/widgets/otp_glow_icon.dart';
import 'package:nexg/widgets/primary_button.dart';

class OtpScreen extends StatelessWidget {
  OtpScreen({super.key});

  final OtpController controller = Get.put(OtpController());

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
                      children: [
                        const SizedBox(height: 24),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: GestureDetector(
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
                        ),

                        const SizedBox(height: 48),

                        OtpGlowIcon(imagePath: 'assets/otp.png'),
                        const SizedBox(height: 40),

                        Text(
                          'Enter code',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontSize: 24,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        const SizedBox(height: 14),

                        Text(
                          'Sent to you@example.com',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white38,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 34),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(
                            6,
                            (index) => _OtpBox(
                              controller: controller.otpControllers[index],
                              focusNode: controller.focusNodes[index],
                              onChanged: (value) =>
                                  controller.onOtpChanged(value, index),
                            ),
                          ),
                        ),

                        const SizedBox(height: 26),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            6,
                            (index) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: index < 2
                                    ? Colors.white24
                                    : Colors.white12,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 36),

                        PrimaryButton(
                          text: 'Verify',
                          onPressed: controller.onVerify,
                        ),

                        const SizedBox(height: 22),

                        Obx(
                          () => GestureDetector(
                            onTap: controller.secondsRemaining.value == 0
                                ? controller.onResend
                                : null,
                            child: Text(
                              controller.secondsRemaining.value == 0
                                  ? 'Resend code'
                                  : 'Resend in ${controller.secondsRemaining.value}s',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white38,
                                fontSize: 14,
                              ),
                            ),
                          ),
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

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 46,
      height: 54,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: theme.textTheme.titleMedium?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: theme.cardColor,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: theme.dividerColor, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: theme.colorScheme.primary,
              width: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}
