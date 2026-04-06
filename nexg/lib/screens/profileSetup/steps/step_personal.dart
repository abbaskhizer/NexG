import 'dart:math';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/profileSetup/steps/step_personal_controller.dart';
import 'package:nexg/widgets/auth_input_field.dart';

class StepPersonal extends StatelessWidget {
  StepPersonal({super.key});

  final StepPersonalController controller = Get.put(StepPersonalController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final textTheme = theme.textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),

          Center(
            child: Column(
              children: [
                Stack(
                  children: [
                    CustomPaint(
                      painter: DottedCirclePainter(
                        color: Colors.white.withOpacity(0.3),
                        strokeWidth: 1.2,
                        dashWidth: 4,
                        dashSpace: 3,
                      ),
                      child: Container(
                        width: 110,
                        height: 110,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white.withOpacity(0.4),
                          size: 28,
                        ),
                      ),
                    ),

                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.upload,
                          size: 16,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  "Upload photo",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.4),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 22),

          Text(
            'Date of Birth',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          AuthInputField(
            hintText: controller.dobController.text,
            prefixIcon: Icons.calendar_today_outlined,
          ),

          const SizedBox(height: 16),

          Text(
            'Gender',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Obx(
            () => Row(
              children: [
                Expanded(
                  child: _SelectableChip(
                    title: 'Male',
                    selected: controller.selectedGender.value == 'Male',
                    onTap: () => controller.setGender('Male'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SelectableChip(
                    title: 'Female',
                    selected: controller.selectedGender.value == 'Female',
                    onTap: () => controller.setGender('Female'),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          Text(
            'Current Address',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller.addressController,
            decoration: InputDecoration(
              hintText: 'Enter your address',
              fillColor: theme.cardColor,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            'Home District',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Obx(
            () => InkWell(
              onTap: () => _showDistrictSheet(context),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: primary.withOpacity(0.9), width: 1),
                ),
                child: Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 18, color: primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            controller.selectedDistrict.value,
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            controller.district.value,
                            style: textTheme.bodySmall?.copyWith(
                              color: Colors.white.withOpacity(0.45),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down_rounded, color: primary),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 6),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/location.png', height: 10, width: 10),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Your profile will be matched to jobs in this district',
                  style: textTheme.bodySmall?.copyWith(
                    color: primary,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            'About You',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller.aboutController,
            maxLines: 4,
            decoration: InputDecoration(
              fillColor: theme.cardColor,
              hintText: 'Brief description about yourself...',
              alignLabelWithHint: true,
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void _showDistrictSheet(BuildContext context) {
    final List<String> districts = [
      'Bukit Bintang',
      'Cheras',
      'Setiawangsa',
      'Wangsa Maju',
      'Titiwangsa',
    ];

    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Select Home District',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ...districts.map(
                  (district) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(district),
                    trailing: Obx(
                      () => controller.selectedDistrict.value == district
                          ? Icon(
                              Icons.check_circle,
                              color: Theme.of(context).colorScheme.primary,
                            )
                          : const SizedBox.shrink(),
                    ),
                    onTap: () {
                      controller.setDistrict(district);
                      Get.back();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectableChip extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _SelectableChip({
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
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? primary : theme.colorScheme.surface,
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

class DottedCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;

  DottedCirclePainter({
    required this.color,
    this.strokeWidth = 1,
    this.dashWidth = 4,
    this.dashSpace = 3,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.width / 2;
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    double circumference = 2 * pi * radius;
    double dashCount = circumference / (dashWidth + dashSpace);

    for (int i = 0; i < dashCount; i++) {
      double startAngle = (i * (dashWidth + dashSpace)) / radius;
      double sweepAngle = dashWidth / radius;

      canvas.drawArc(
        Rect.fromCircle(center: Offset(radius, radius), radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
