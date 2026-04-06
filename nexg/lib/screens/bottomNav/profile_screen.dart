import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/bottomNav/profile_controller.dart';
import 'package:nexg/widgets/main_top_bar.dart';
import 'package:nexg/widgets/primary_button.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                children: [
                  MainTopBar(),

                  const SizedBox(height: 42),

                  InkWell(
                    onTap: () {},
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.colorScheme.primary,
                            width: 2,
                          ),
                        ),
                        child: CircleAvatar(
                          backgroundColor: theme.cardColor,
                          radius: 40,
                          child: Image.asset(
                            'assets/person.png',
                            height: 20,
                            width: 20,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Center(
                    child: Text(
                      'Ahmad Rizal',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: _statCard(
                            context,
                            value: '12',
                            label: 'Applied',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _statCard(context, value: '3', label: 'Saved'),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  _profileMenuTile(
                    context,
                    icon: Icons.person_2_outlined,
                    title: 'My Profile',
                    onTap: controller.onMyProfileTap,
                  ),

                  const SizedBox(height: 8),

                  _profileMenuTile(
                    context,
                    icon: Icons.description_outlined,
                    title: 'My Applications',
                    trailingText: '3',
                    onTap: controller.onApplicationsTap,
                  ),

                  const SizedBox(height: 8),

                  _profileMenuTile(
                    context,
                    icon: Icons.bookmark_border,
                    title: 'Saved Jobs',
                    trailingText: '5',
                    onTap: controller.onSavedJobsTap,
                  ),

                  const SizedBox(height: 8),

                  _profileMenuTile(
                    context,
                    icon: Icons.work_outline,
                    title: 'My Jobs',

                    onTap: controller.onMyJobsTap,
                  ),
                  const SizedBox(height: 8),

                  _profileMenuTile(
                    context,
                    icon: Icons.language,
                    title: 'Language',
                    trailingText: 'EN',
                    onTap: controller.onLanguageTap,
                  ),

                  const SizedBox(height: 8),

                  _profileMenuTile(
                    context,
                    icon: Icons.help_outline,
                    title: 'Help & Support',
                    onTap: controller.onHelpTap,
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: PrimaryButton(
                      text: 'Logout',
                      onPressed: () => controller.onLogoutTap(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(
    BuildContext context, {
    required String value,
    required String label,
  }) {
    final theme = Theme.of(context);

    return Container(
      height: 78,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.textTheme.bodySmall?.color?.withOpacity(.45),
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileMenuTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? trailingText,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: theme.dividerColor),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: theme.colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (trailingText != null) ...[
              Text(
                trailingText,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.textTheme.bodySmall?.color?.withOpacity(.45),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Icon(
              Icons.chevron_right,
              size: 20,
              color: theme.textTheme.bodySmall?.color?.withOpacity(.45),
            ),
          ],
        ),
      ),
    );
  }
}
