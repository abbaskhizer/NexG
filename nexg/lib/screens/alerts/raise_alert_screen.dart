import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/alerts/raise_alert_controller.dart';
import 'package:nexg/widgets/main_top_bar.dart';

class RaiseAlertScreen extends StatelessWidget {
  RaiseAlertScreen({super.key});

  final RaiseAlertController controller = Get.put(RaiseAlertController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      //  bottomNavigationBar: AlertBottomNavBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 10),
              MainTopBar(),
              const SizedBox(height: 28),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _CircleIconButton(
                            icon: Icons.close,
                            onTap: () => Get.back(),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Raise High Alert',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      Text(
                        'Alert Level',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                      const SizedBox(height: 10),

                      Obx(
                        () => Row(
                          children: controller.levels.map((level) {
                            final isSelected =
                                controller.selectedLevel.value == level;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: level != controller.levels.last
                                      ? 8
                                      : 0,
                                ),
                                child: _SelectableChip(
                                  label: level,
                                  selected: isSelected,
                                  onTap: () => controller.selectLevel(level),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                      const SizedBox(height: 18),
                      Text(
                        'Alert Title',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: controller.titleController,
                        decoration: InputDecoration(
                          fillColor: theme.cardColor,
                          hintText: 'Enter alert title...',
                          hintStyle: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: Colors.white.withOpacity(.7),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
                      Text(
                        'Description',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: controller.descriptionController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          fillColor: theme.cardColor,
                          hintText: 'Describe the alert details...',
                          hintStyle: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: Colors.white.withOpacity(.7),
                          ),
                          alignLabelWithHint: true,
                        ),
                      ),

                      const SizedBox(height: 18),
                      Text(
                        'Affected Region',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Obx(
                        () => InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: controller.openRegionPicker,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 18,
                            ),
                            decoration: BoxDecoration(
                              color: theme.cardColor ?? cs.surface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: theme.dividerColor),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    controller.selectedRegions.isEmpty
                                        ? 'Select regions...'
                                        : controller.selectedRegions.join(', '),
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: controller.selectedRegions.isEmpty
                                          ? theme
                                                .inputDecorationTheme
                                                .hintStyle
                                                ?.color
                                          : theme.textTheme.bodyMedium?.color,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Icon(
                                  Icons.location_on_outlined,
                                  color: kPrimaryColor,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
                      Text(
                        'Source Authority',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Obx(
                        () => Row(
                          children: controller.sources.map((source) {
                            final isSelected = controller.selectedSources
                                .contains(source);
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: source != controller.sources.last
                                      ? 8
                                      : 0,
                                ),
                                child: _SelectableChip(
                                  label: source,
                                  selected: isSelected,
                                  onTap: () => controller.toggleSource(source),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: controller.submitAlert,
                          icon: const Icon(Icons.send_outlined, size: 18),
                          label: const Text('Broadcast Alert'),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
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

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: theme.cardColor,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: Colors.white70),
      ),
    );
  }
}

class _SelectableChip extends StatelessWidget {
  const _SelectableChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? kPrimaryColor.withOpacity(.12) : theme.cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? kPrimaryColor.withOpacity(.45)
                : theme.dividerColor,
          ),
        ),
        child: Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: selected ? kPrimaryColor : Colors.grey.shade500,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
