import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/profile/profile_detail_controller.dart';
import 'package:nexg/widgets/primary_button.dart';

class ProfileDetailsScreen extends StatelessWidget {
  ProfileDetailsScreen({super.key});

  final ProfileDetailsController controller = Get.put(
    ProfileDetailsController(),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.cardColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: controller.onBack,
                        child: IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(
                            Icons.arrow_back,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text('My Profile', style: theme.textTheme.titleMedium),
                    ],
                  ),

                  const SizedBox(height: 30),

                  Center(
                    child: Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.colorScheme.primary,
                              width: 1.5,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 40,
                            backgroundColor: theme.scaffoldBackgroundColor,
                            child: Image.asset(
                              'assets/person.png',
                              height: 20,
                              width: 20,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {},
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  Center(
                    child: Obx(
                      () => Text(
                        controller.name.value,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  _sectionTitle(context, 'Personal Information'),

                  const SizedBox(height: 10),

                  _cardBox(
                    context,
                    child: Column(
                      children: [
                        _infoTile(
                          context,
                          Icons.person,
                          'Full Name',
                          controller.name.value,
                        ),
                        const Divider(height: 0),

                        _infoTile(
                          context,
                          Icons.email,
                          'Email',
                          controller.email.value,
                        ),
                        const Divider(height: 0),
                        _infoTile(
                          context,
                          Icons.phone,
                          'Phone',
                          controller.phone.value,
                        ),
                        const Divider(height: 0),
                        _infoTile(
                          context,
                          Icons.calendar_today,
                          'Date of Birth',
                          controller.dob.value,
                        ),
                        const Divider(height: 0),
                        _infoTile(
                          context,
                          Icons.location_on,
                          'Location',
                          controller.location.value,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  _sectionTitle(context, 'Work Experience'),

                  const SizedBox(height: 10),

                  _cardBox(
                    context,
                    child: Column(
                      children: [
                        _experienceTile(
                          context,
                          'Senior UI Designer',
                          'Tokopedia · Full-time',
                          'Jan 2022 — Present · 2 yrs',
                          type: 'work',
                        ),
                        const Divider(),
                        _experienceTile(
                          context,
                          'UI/UX Designer',
                          'Gojek · Full-time',
                          'Mar 2020 — Dec 2021 · 1 yr 10 mos',
                          type: 'work',
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '+ Add Experience',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  _sectionTitle(context, 'Education'),

                  const SizedBox(height: 10),

                  _cardBox(
                    context,
                    child: Column(
                      children: [
                        _experienceTile(
                          context,
                          'Universitas Indonesia',
                          'Bachelor of Computer Science',
                          '2014 — 2018',
                          type: 'education',
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '+ Add Education',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  _sectionTitle(context, 'Skills'),

                  const SizedBox(height: 10),

                  _cardBox(
                    context,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _skillChip(context, 'React'),
                        _skillChip(context, 'JavaScript'),
                        _skillChip(context, 'UI/UX'),
                        _skillChip(context, 'Figma'),
                        _skillChip(context, 'Node.js'),
                        _skillChip(context, 'TypeScript'),
                        _addChip(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: PrimaryButton(
                text: 'Save Changes',
                onPressed: () => controller.onSave(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    final theme = Theme.of(context);
    return Text(
      title,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.textTheme.bodySmall?.color?.withOpacity(.6),
      ),
    );
  }

  Widget _infoTile(
    BuildContext context,
    IconData icon,
    String title,
    String value,
  ) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(color: theme.scaffoldBackgroundColor),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.bodySmall),
                const SizedBox(height: 2),
                Text(value, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: theme.textTheme.bodySmall?.color?.withOpacity(.5),
          ),
        ],
      ),
    );
  }

  Widget _cardBox(BuildContext context, {required Widget child}) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.dividerColor),
      ),
      child: child,
    );
  }

  Widget _experienceTile(
    BuildContext context,
    String title,
    String sub,
    String date, {
    required String type,
  }) {
    final theme = Theme.of(context);

    String imagePath;

    if (type == 'work') {
      imagePath = 'assets/work.png';
    } else if (type == 'education') {
      imagePath = 'assets/job.png';
    } else {
      imagePath = 'assets/work.png';
    }

    return Row(
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Image.asset(
              imagePath,
              height: 20,
              width: 20,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.bodyMedium),
              Text(
                sub,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.textTheme.bodySmall?.color?.withOpacity(.6),
                ),
              ),
              Text(
                date,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.textTheme.bodySmall?.color?.withOpacity(.4),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _skillChip(BuildContext context, String text) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.primary),
      ),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  Widget _addChip(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.add, size: 14),
          const SizedBox(width: 4),
          Text('Add', style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
