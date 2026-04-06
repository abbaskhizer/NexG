import 'package:flutter/material.dart';

class OtpGlowIcon extends StatelessWidget {
  final String imagePath;

  const OtpGlowIcon({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.10),
            blurRadius: 60,
            spreadRadius: 5,
          ),

          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.14),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.10),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Center(
            child: Image.asset(
              imagePath,
              width: 34,
              height: 34,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
