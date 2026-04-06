import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/applicantSelection/applicant_detail_controller.dart';

class ApplicantDetailScreen extends StatelessWidget {
  ApplicantDetailScreen({super.key});

  final ApplicantDetailController controller = Get.put(
    ApplicantDetailController(),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.cardColor,
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(18, 8, 18, 16),
        child: SizedBox(
          height: 56,
          child: Obx(
            () => ElevatedButton.icon(
              onPressed: controller.startChat,
              icon: Image.asset(
                'assets/chat.png',
                height: 15,
                width: 15,
                color: Colors.black,
              ),
              label: Text(
                'Start Chat with ${controller.name.value.split(' ').first}',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(theme: theme),
              const SizedBox(height: 26),
              _ProfileSection(controller: controller),
              const SizedBox(height: 22),
              _ContactRow(controller: controller),
              const SizedBox(height: 18),
              _SectionTitle(title: 'Application Details'),
              const SizedBox(height: 10),
              _ApplicationDetailsCard(controller: controller),
              const SizedBox(height: 18),
              _SectionTitle(title: 'Skills'),
              const SizedBox(height: 10),
              _SkillsWrap(controller: controller),
              const SizedBox(height: 18),
              _SectionTitle(title: 'Why Interested'),
              const SizedBox(height: 10),
              _WhyInterestedCard(controller: controller),
              const SizedBox(height: 12),
              _ResumeCard(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final ThemeData theme;

  const _Header({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () => Get.back(),
            icon: Icon(
              Icons.arrow_back,
              size: 16,
              color: theme.textTheme.bodyLarge?.color,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          'Applicant Detail',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ProfileSection extends StatelessWidget {
  final ApplicantDetailController controller;

  const _ProfileSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(
      () => Center(
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF485D14),
                border: Border.all(color: theme.colorScheme.primary, width: 1),
              ),
              alignment: Alignment.center,
              child: Text(
                controller.initials.value,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              controller.name.value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              controller.role.value,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.textTheme.bodyMedium?.color?.withOpacity(0.45),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (controller.shortListed.value)
                  const _StatusBadge(text: 'Shortlisted'),
                if (controller.shortListed.value) const SizedBox(width: 8),
                Container(
                  width: 3,
                  height: 3,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  controller.matchPercent.value,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final ApplicantDetailController controller;

  const _ContactRow({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        children: [
          Expanded(
            child: _ContactCard(
              icon: Icons.email_outlined,
              title: 'Email',
              value: controller.email.value,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _ContactCard(
              icon: Icons.call_outlined,
              title: 'Phone',
              value: controller.phone.value,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _ContactCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 15, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.45),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ApplicationDetailsCard extends StatelessWidget {
  final ApplicantDetailController controller;

  const _ApplicationDetailsCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            _DetailTile(
              icon: Icons.work_outline_rounded,
              title: 'Experience',
              value: controller.experience.value,
            ),
            _DividerLine(theme: theme),
            _DetailTile(
              icon: Icons.school_outlined,
              title: 'Education',
              value: controller.education.value,
            ),
            _DividerLine(theme: theme),
            _DetailTile(
              icon: Icons.attach_money_rounded,
              title: 'Expected Salary',
              value: controller.expectedSalary.value,
            ),
            _DividerLine(theme: theme),
            _DetailTile(
              icon: Icons.access_time_rounded,
              title: 'Notice Period',
              value: controller.noticePeriod.value,
            ),
            _DividerLine(theme: theme),
            _DetailTile(
              icon: Icons.open_in_new_rounded,
              title: 'Portfolio',
              value: controller.portfolio.value,
              highlight: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool highlight;

  const _DetailTile({
    required this.icon,
    required this.title,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 14, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withOpacity(0.35),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: highlight ? theme.colorScheme.primary : null,
                    fontWeight: highlight ? FontWeight.w500 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillsWrap extends StatelessWidget {
  final ApplicantDetailController controller;

  const _SkillsWrap({required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(
      () => Wrap(
        spacing: 8,
        runSpacing: 10,
        children: controller.skills
            .map(
              (skill) => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  skill,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _WhyInterestedCard extends StatelessWidget {
  final ApplicantDetailController controller;

  const _WhyInterestedCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(
      () => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          controller.whyInterested.value,
          style: theme.textTheme.bodyMedium?.copyWith(
            height: 1.7,
            color: theme.textTheme.bodyMedium?.color?.withOpacity(0.72),
          ),
        ),
      ),
    );
  }
}

class _ResumeCard extends StatelessWidget {
  final ApplicantDetailController controller;

  const _ResumeCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(
      () => InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: controller.downloadResume,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.description_outlined,
                  color: theme.colorScheme.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.resumeName.value,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Tap to download',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.textTheme.bodySmall?.color?.withOpacity(
                          0.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.35),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      title,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.textTheme.bodyMedium?.color?.withOpacity(0.45),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String text;

  const _StatusBadge({required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withOpacity(0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DividerLine extends StatelessWidget {
  final ThemeData theme;

  const _DividerLine({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: theme.dividerColor.withOpacity(0.5),
      indent: 14,
      endIndent: 14,
    );
  }
}
