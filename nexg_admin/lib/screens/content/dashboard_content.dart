import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/controller/content/dashboard_content_controller.dart';
import 'package:nexg_admin/model/dashboard_modal.dart';
import 'package:nexg_admin/utils.dart/size_config.dart';

class DashboardContentScreen extends StatelessWidget {
  const DashboardContentScreen({super.key});

  bool get isCompactWeb => SizeConfig.screenWidth < 1200;
  double get gap => isCompactWeb ? 16 : 18;

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());

    return Container(
      width: double.infinity,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Obx(
              () => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: _RevenueCard(
                      revenue: controller.revenue.value,
                      growth: controller.revenueGrowth.value,
                      activeSubs: controller.activeSubs.value,
                      trials: controller.trials.value,
                      jobsPosted: controller.jobsPosted.value,
                    ),
                  ),
                  SizedBox(width: gap),
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        _StatCard(item: controller.stats[0]),
                        SizedBox(height: gap),
                        _StatCard(item: controller.stats[1]),
                      ],
                    ),
                  ),
                  SizedBox(width: gap),
                  Expanded(
                    flex: 4,
                    child: _PendingReviewCard(
                      title: controller.pendingTitle.value,
                      subtitle: controller.pendingSubtitle.value,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: gap),
            Obx(
              () => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: _UserGrowthCard(
                      labels: controller.chartLabels.toList(),
                      values: controller.chartValues.toList(),
                    ),
                  ),
                  SizedBox(width: gap),
                  Expanded(
                    flex: 4,
                    child: _TopDistrictsCard(
                      districts: controller.districts.toList(),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: gap),
            Obx(
              () => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: _RecentActivityCard(
                      activities: controller.activities.toList(),
                    ),
                  ),
                  SizedBox(width: gap),
                  Expanded(
                    flex: 4,
                    child: _RecentRegistrationCard(
                      registrations: controller.registrations.toList(),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: gap),
          ],
        ),
      ),
    );
  }
}

class _RevenueCard extends StatelessWidget {
  final String revenue;
  final String growth;
  final int activeSubs;
  final int trials;
  final int jobsPosted;

  const _RevenueCard({
    required this.revenue,
    required this.growth,
    required this.activeSubs,
    required this.trials,
    required this.jobsPosted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 180,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -18,
            right: -4,
            child: Container(
              height: 94,
              width: 94,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.12),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Monthly Revenue',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.black87,
                  fontSize: SizeConfig.sp(12, baseWidth: 1440),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    revenue,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                      fontSize: SizeConfig.sp(26, baseWidth: 1440),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.22),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      growth,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: SizeConfig.sp(10, baseWidth: 1440),
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: _RevenueMiniStat(
                      value: '$activeSubs',
                      label: 'Active Subs',
                    ),
                  ),
                  _RevenueDivider(),
                  Expanded(
                    child: _RevenueMiniStat(value: '$trials', label: 'Trials'),
                  ),
                  _RevenueDivider(),
                  Expanded(
                    child: _RevenueMiniStat(
                      value: '$jobsPosted',
                      label: 'Job Posted',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RevenueMiniStat extends StatelessWidget {
  final String value;
  final String label;

  const _RevenueMiniStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w800,
            fontSize: SizeConfig.sp(16, baseWidth: 1440),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.black87,
            fontSize: SizeConfig.sp(11, baseWidth: 1440),
          ),
        ),
      ],
    );
  }
}

class _RevenueDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 14),
      color: Colors.black.withOpacity(.28),
    );
  }
}

class _StatCard extends StatelessWidget {
  final DashboardStatModel item;

  const _StatCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      height: 81,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: primary.withOpacity(.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(item.icon, color: primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: SizeConfig.sp(18, baseWidth: 1440),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  item.title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white54,
                    fontSize: SizeConfig.sp(11, baseWidth: 1440),
                  ),
                ),
              ],
            ),
          ),
          Text(
            item.change,
            style: theme.textTheme.bodySmall?.copyWith(
              color: const Color(0xFF22C55E),
              fontWeight: FontWeight.w700,
              fontSize: SizeConfig.sp(10, baseWidth: 1440),
            ),
          ),
        ],
      ),
    );
  }
}

class _PendingReviewCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const _PendingReviewCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.notifications_active_outlined,
                  color: Colors.orange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: SizeConfig.sp(15, baseWidth: 1440),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white54,
              fontSize: SizeConfig.sp(11, baseWidth: 1440),
            ),
          ),
          const Spacer(),
          Text(
            'View Details  ›',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
              fontSize: SizeConfig.sp(13, baseWidth: 1440),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserGrowthCard extends StatelessWidget {
  final List<String> labels;
  final List<double> values;

  const _UserGrowthCard({required this.labels, required this.values});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minHeight: 300),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'User Growth',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: SizeConfig.sp(15, baseWidth: 1440),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.06),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Last 6 Months',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white54,
                    fontSize: SizeConfig.sp(10, baseWidth: 1440),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 220,
            child: CustomPaint(
              painter: _LineChartPainter(
                labels: labels,
                values: values,
                lineColor: theme.colorScheme.primary,
              ),
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopDistrictsCard extends StatelessWidget {
  final List<DistrictModel> districts;

  const _TopDistrictsCard({required this.districts});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final maxValue = districts
        .map((e) => e.value)
        .reduce((a, b) => a > b ? a : b)
        .toDouble();

    return Container(
      constraints: const BoxConstraints(minHeight: 300),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Top Districts',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: SizeConfig.sp(15, baseWidth: 1440),
                ),
              ),
              const Spacer(),
              Text(
                'View All',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontSize: SizeConfig.sp(10, baseWidth: 1440),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: districts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = districts[index];
              final progress = item.value / maxValue;

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        item.name,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: SizeConfig.sp(11, baseWidth: 1440),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item.value.toString(),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white38,
                          fontSize: SizeConfig.sp(10, baseWidth: 1440),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 5,
                      backgroundColor: const Color(0xFF2A2F3A),
                      valueColor: AlwaysStoppedAnimation(item.color),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RecentActivityCard extends StatelessWidget {
  final List<ActivityModel> activities;

  const _RecentActivityCard({required this.activities});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minHeight: 300),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Recent Activity',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: SizeConfig.sp(15, baseWidth: 1440),
                ),
              ),
              const Spacer(),
              Text(
                'View All',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontSize: SizeConfig.sp(10, baseWidth: 1440),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = activities[index];

              return Container(
                constraints: const BoxConstraints(minHeight: 52),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.05),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: item.iconColor.withOpacity(.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(item.icon, color: item.iconColor, size: 16),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: SizeConfig.sp(12, baseWidth: 1440),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white54,
                              fontSize: SizeConfig.sp(10, baseWidth: 1440),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        item.time,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white38,
                          fontSize: SizeConfig.sp(9, baseWidth: 1440),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RecentRegistrationCard extends StatelessWidget {
  final List<RegistrationModel> registrations;

  const _RecentRegistrationCard({required this.registrations});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return const Color(0xFFD7F24A);
      case 'free':
        return const Color(0xFF6B7280);
      case 'author':
        return const Color(0xFFFFD84D);
      default:
        return Colors.white54;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minHeight: 300),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Recent Registration',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: SizeConfig.sp(15, baseWidth: 1440),
                ),
              ),
              const Spacer(),
              Text(
                'View All',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontSize: SizeConfig.sp(10, baseWidth: 1440),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: registrations.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = registrations[index];

              return Container(
                constraints: const BoxConstraints(minHeight: 52),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.05),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.white10,
                      child: Text(
                        item.name.isNotEmpty ? item.name[0] : 'A',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: SizeConfig.sp(11, baseWidth: 1440),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: SizeConfig.sp(12, baseWidth: 1440),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${item.location} · ${item.date}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white54,
                              fontSize: SizeConfig.sp(10, baseWidth: 1440),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _statusColor(item.status).withOpacity(.14),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item.status,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: _statusColor(item.status),
                          fontWeight: FontWeight.w700,
                          fontSize: SizeConfig.sp(10, baseWidth: 1440),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<String> labels;
  final List<double> values;
  final Color lineColor;

  _LineChartPainter({
    required this.labels,
    required this.values,
    required this.lineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    const left = 26.0;
    const right = 16.0;
    const top = 22.0;
    const bottom = 22.0;

    final chartWidth = size.width - left - right;
    final chartHeight = size.height - top - bottom;

    final gridPaint = Paint()
      ..color = Colors.white30
      ..strokeWidth = 1;

    for (int i = 0; i < 4; i++) {
      final y = top + (chartHeight / 3) * i;
      canvas.drawLine(
        Offset(left, y),
        Offset(size.width - right, y),
        gridPaint,
      );
    }

    final minVal = values.reduce((a, b) => a < b ? a : b);
    final maxVal = values.reduce((a, b) => a > b ? a : b);
    final range = (maxVal - minVal) == 0 ? 1 : (maxVal - minVal);

    final points = <Offset>[];
    for (int i = 0; i < values.length; i++) {
      final x = values.length == 1
          ? left + chartWidth / 2
          : left + (chartWidth / (values.length - 1)) * i;
      final y =
          top + chartHeight - ((values[i] - minVal) / range) * chartHeight;
      points.add(Offset(x, y));
    }

    final fillPath = Path()..moveTo(points.first.dx, size.height - bottom);
    for (final point in points) {
      fillPath.lineTo(point.dx, point.dy);
    }
    fillPath.lineTo(points.last.dx, size.height - bottom);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [lineColor.withOpacity(.28), lineColor.withOpacity(.02)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, linePaint);

    final pointPaint = Paint()..color = lineColor;
    for (final point in points) {
      canvas.drawCircle(point, 4, pointPaint);
      canvas.drawCircle(point, 2, Paint()..color = Colors.white);
    }

    for (int i = 0; i < labels.length && i < values.length; i++) {
      final x = values.length == 1
          ? left + chartWidth / 2
          : left + (chartWidth / (values.length - 1)) * i;
      final textPainter = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(
            color: Colors.white38,
            fontSize: SizeConfig.sp(10, baseWidth: 1440),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, size.height - 14),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) {
    return oldDelegate.values != values || oldDelegate.labels != labels;
  }
}
