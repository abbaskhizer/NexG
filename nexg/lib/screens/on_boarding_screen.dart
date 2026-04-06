import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/on_boarding_controller.dart';

class OnBoardingScreen extends StatelessWidget {
  OnBoardingScreen({super.key});

  final OnBoardingController controller = Get.put(OnBoardingController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: PageView.builder(
          controller: controller.pageController,
          onPageChanged: controller.onPageChanged,
          itemCount: controller.onboardingData.length,
          itemBuilder: (context, index) {
            final item = controller.onboardingData[index];

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: controller.skip,
                      child: Text(
                        'Skip',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.textTheme.bodySmall?.color!.withOpacity(
                            .3,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Center(
                            child: Image.asset(
                              item['image']!,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        Expanded(
                          flex: 3,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildTitle(context, index),

                              const SizedBox(height: 18),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                child: Text(
                                  item['description']!,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.textTheme.bodySmall?.color!
                                        .withOpacity(.4),
                                    height: 1.6,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              controller.onboardingData.length,
                              (dotIndex) {
                                final isActive =
                                    dotIndex == controller.currentPage.value;

                                return Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  width: isActive ? 22 : 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: isActive
                                        ? (dotIndex == 1
                                              ? Colors.tealAccent
                                              : theme.colorScheme.primary)
                                        : theme.dividerColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: controller.nextPage,
                            child: Text(item['buttonText']!),
                          ),
                        ),

                        const SizedBox(height: 18),

                        Container(
                          width: 120,
                          height: 4,
                          decoration: BoxDecoration(
                            color: theme.dividerColor.withOpacity(.4),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context, int index) {
    final theme = Theme.of(context);

    if (index == 0) {
      return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: theme.textTheme.titleLarge?.copyWith(height: 1.35),
          children: [
            TextSpan(text: 'Discover ', style: theme.textTheme.titleLarge),
            TextSpan(
              text: 'opportunities',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            TextSpan(text: '\naround you', style: theme.textTheme.titleLarge),
          ],
        ),
      );
    }

    if (index == 1) {
      return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: theme.textTheme.titleLarge?.copyWith(height: 1.35),
          children: [
            TextSpan(text: 'Connect ', style: theme.textTheme.titleLarge),
            TextSpan(
              text: 'face to face',
              style: theme.textTheme.titleLarge?.copyWith(
                color: Colors.tealAccent,
              ),
            ),
            TextSpan(text: '\nanywhere', style: theme.textTheme.titleLarge),
          ],
        ),
      );
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: theme.textTheme.titleLarge?.copyWith(height: 1.35),
        children: [
          TextSpan(text: 'One app, ', style: theme.textTheme.titleLarge),
          TextSpan(
            text: 'endless possibilities',
            style: theme.textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}
