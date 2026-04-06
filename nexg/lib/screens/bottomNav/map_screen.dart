import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg/controller/bottomNav/map_controller.dart';
import 'package:nexg/widgets/main_top_bar.dart';

class MapScreen extends StatelessWidget {
  MapScreen({super.key});

  final MapController controller = Get.put(MapController());

  static const String mapImageUrl =
      'https://images.unsplash.com/photo-1524661135-423995f22d0b?auto=format&fit=crop&w=1200&q=80';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final Color primary = colorScheme.primary;
    final Color scaffoldBg = theme.scaffoldBackgroundColor;
    final Color surface = theme.cardColor;
    final Color onSurface = colorScheme.onSurface;
    final Color mutedText = theme.brightness == Brightness.dark
        ? const Color(0xFF9C9CA1)
        : const Color(0xFF667085);
    final Color searchBg = theme.brightness == Brightness.dark
        ? const Color(0xFF3A3A3D)
        : Colors.white;
    final Color iconCircleBg = theme.brightness == Brightness.dark
        ? Colors.white.withOpacity(0.08)
        : Colors.black.withOpacity(0.05);
    final Color mapActionBg = theme.brightness == Brightness.dark
        ? const Color(0xFF2B2B2E)
        : Colors.white;
    final bool isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Stack(
        children: [
          Positioned.fill(
            child: Column(
              children: [
                Container(height: 230, color: scaffoldBg),
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(child: _networkMapBackground(isDark)),

                      Obx(
                        () => Stack(
                          children: controller.markers.map((marker) {
                            return Positioned(
                              top: marker.top,
                              left: marker.left,
                              right: marker.right,
                              bottom: marker.bottom,
                              child: _markerChip(context, marker.title),
                            );
                          }).toList(),
                        ),
                      ),

                      Positioned(
                        right: 18,
                        bottom: 140,
                        child: GestureDetector(
                          onTap: controller.onLocationTap,
                          child: Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: mapActionBg,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(
                                    isDark ? 0.18 : 0.08,
                                  ),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.navigation_rounded,
                              color: primary,
                              size: 22,
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 20,
                        child: nearestJobCard(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
                  child: MainTopBar(),
                ),
                const SizedBox(height: 18),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: surface,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Obx(() {
                      final selected = controller.selectedView.value;
                      return Row(
                        children: [
                          Expanded(
                            child: _toggleButton(
                              context,
                              title: 'Map View',
                              selected: selected == 'Map View',
                              onTap: () => controller.changeView('Map View'),
                            ),
                          ),
                          Expanded(
                            child: _toggleButton(
                              context,
                              title: 'List View',
                              selected: selected == 'List View',
                              onTap: () => controller.changeView('List View'),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 14),

                SizedBox(
                  height: 42,
                  child: Obx(() {
                    final selectedRate = controller.selectedRate.value;

                    return ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.rateFilters.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final item = controller.rateFilters[index];
                        final isSelected = selectedRate == item;

                        return GestureDetector(
                          onTap: () => controller.selectRate(item),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected ? primary : surface,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: isSelected
                                    ? primary
                                    : onSurface.withOpacity(0.12),
                              ),
                            ),
                            child: Text(
                              item,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: isSelected ? Colors.black : mutedText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),
              ],
            ),
          ),

          Positioned(
            top: 250,
            left: 16,
            right: 16,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: searchBg,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.14 : 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.searchController,
                style: theme.textTheme.bodyMedium?.copyWith(color: onSurface),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  contentPadding: const EdgeInsets.symmetric(vertical: 17),
                  prefixIcon: Icon(Icons.search, color: mutedText),
                  hintText: 'Search location',
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                    color: mutedText,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _networkMapBackground(bool isDark) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          mapImageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const Center(child: CircularProgressIndicator());
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: const Color(0xFFEAEAEA),
              alignment: Alignment.center,
              child: const Text(
                'Map image failed to load',
                style: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          },
        ),
        Container(
          color: isDark
              ? Colors.black.withOpacity(0.12)
              : Colors.white.withOpacity(0.05),
        ),
      ],
    );
  }

  Widget _topIcon(BuildContext context, IconData icon, Color backgroundColor) {
    final theme = Theme.of(context);
    final iconColor = theme.brightness == Brightness.dark
        ? const Color(0xFFB7B7BB)
        : const Color(0xFF475467);

    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      child: Icon(icon, color: iconColor, size: 20),
    );
  }

  Widget _toggleButton(
    BuildContext context, {
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final mutedText = theme.brightness == Brightness.dark
        ? const Color(0xFF8B8B90)
        : const Color(0xFF667085);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? primary : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: selected ? Colors.black : mutedText,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _markerChip(BuildContext context, String text) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final surface = theme.cardColor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              theme.brightness == Brightness.dark ? 0.18 : 0.06,
            ),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: primary,
          fontWeight: FontWeight.w800,
          fontSize: 15,
        ),
      ),
    );
  }
}

Widget nearestJobCard(BuildContext context) {
  final theme = Theme.of(context);
  final primary = theme.colorScheme.primary;

  return Container(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
    decoration: BoxDecoration(
      color: const Color(0xFF2B2B2E),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// drag indicator
        Center(
          child: Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        /// title
        Text(
          'NEAREST TO YOU',
          style: theme.textTheme.labelSmall?.copyWith(
            color: Colors.white54,
            letterSpacing: 1.2,
          ),
        ),

        const SizedBox(height: 12),

        /// main row
        Row(
          children: [
            /// icon box
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(Icons.inventory_2_outlined, color: primary),
            ),

            const SizedBox(width: 12),

            /// text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Delivery Driver',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'FreshMeal Co - 0.8 km away',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white54,
                    ),
                  ),
                ],
              ),
            ),

            /// price chip
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                'RM90',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
