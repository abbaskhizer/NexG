import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexg_admin/controller/content/report_content_controller.dart';

class ReportsContentScreen extends StatelessWidget {
  ReportsContentScreen({super.key});

  final ReportsContentController controller = Get.put(
    ReportsContentController(),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 38, 40, 28),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Report',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 38,
              ),
            ),
            const SizedBox(height: 28),
            _ReportTabBar(controller: controller),
            const SizedBox(height: 28),
            Expanded(
              child: controller.selectedTab.value == 0
                  ? const _OverviewSection()
                  : const _UsersSection(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportTabBar extends StatelessWidget {
  final ReportsContentController controller;

  const _ReportTabBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1012),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _TabItem(
            title: 'Overview',
            selected: controller.selectedTab.value == 0,
            onTap: () => controller.changeTab(0),
          ),
          _TabItem(
            title: 'Users',
            selected: controller.selectedTab.value == 1,
            onTap: () => controller.changeTab(1),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _TabItem({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(11),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          color: selected
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: selected ? Colors.black : Colors.white.withOpacity(.36),
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _OverviewSection extends StatelessWidget {
  const _OverviewSection();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 980),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Platform Summary',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  'Mar 2024',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(.24),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: const [
                Expanded(
                  child: _SummaryCard(
                    icon: Icons.trending_up_rounded,
                    value: '1,042',
                    label: 'Total Registrations',
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: _SummaryCard(
                    icon: Icons.description_outlined,
                    value: '234',
                    label: 'Trade Published',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const _ActivityCard(),
          ],
        ),
      ),
    );
  }
}

class _UsersSection extends StatelessWidget {
  const _UsersSection();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 980),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'User Breakdown',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white.withOpacity(.28),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 14),
            const _UserBreakdownCard(),
            const SizedBox(height: 22),
            const _RegistrationTrendCard(),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _SummaryCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      decoration: BoxDecoration(
        color: const Color(0xFF111214),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(.04)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(.12),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(
              icon,
              size: 18,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white.withOpacity(.18),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 680,
      height: 340,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      decoration: BoxDecoration(
        color: const Color(0xFF111214),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(.04)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Top Districts by Activity',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              Text(
                'View all',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white.withOpacity(.18),
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 2),
              Icon(
                Icons.chevron_right_rounded,
                size: 16,
                color: Colors.white.withOpacity(.18),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const _DistrictRow(title: 'Selangor', value: '1,842', percent: 1),
          const SizedBox(height: 16),
          const _DistrictRow(title: 'KL', value: '1,567', percent: .85),
          const SizedBox(height: 16),
          const _DistrictRow(title: 'Johor', value: '1,340', percent: .73),
          const SizedBox(height: 16),
          const _DistrictRow(title: 'Penang', value: '980', percent: .53),
          const SizedBox(height: 16),
          const _DistrictRow(title: 'Sabah', value: '670', percent: .35),
        ],
      ),
    );
  }
}

class _DistrictRow extends StatelessWidget {
  final String title;
  final String value;
  final double percent;

  const _DistrictRow({
    required this.title,
    required this.value,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 72,
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 13,
              color: Colors.white.withOpacity(.48),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Stack(
            children: [
              Container(
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.04),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              FractionallySizedBox(
                widthFactor: percent,
                child: Container(
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.primary.withOpacity(.82),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        SizedBox(
          width: 42,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 13,
              color: Colors.white.withOpacity(.20),
            ),
          ),
        ),
      ],
    );
  }
}

class _UserBreakdownCard extends StatelessWidget {
  const _UserBreakdownCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
      decoration: BoxDecoration(
        color: const Color(0xFF111214),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(.04)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 240,
            child: CustomPaint(
              painter: _DonutChartPainter(),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '12.8K',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 28,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Total',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: Colors.white.withOpacity(.20),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 22),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _LegendRow(
                  color: Color(0xFFB7E533),
                  title: 'Active',
                  count: '5,840',
                  percent: '45.6 %',
                ),
                SizedBox(height: 15),
                _LegendRow(
                  color: Color(0xFF4F86F7),
                  title: 'Pending',
                  count: '3,200',
                  percent: '25.0 %',
                ),
                SizedBox(height: 15),
                _LegendRow(
                  color: Color(0xFFF0B44C),
                  title: 'Expired',
                  count: '2,160',
                  percent: '16.9 %',
                ),
                SizedBox(height: 15),
                _LegendRow(
                  color: Color(0xFFE84D8A),
                  title: 'Rejected',
                  count: '1,600',
                  percent: '12.5 %',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  final Color color;
  final String title;
  final String count;
  final String percent;

  const _LegendRow({
    required this.color,
    required this.title,
    required this.count,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 12,
              color: Colors.white.withOpacity(.45),
            ),
          ),
        ),
        SizedBox(
          width: 62,
          child: Text(
            count,
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 12,
              color: Colors.white.withOpacity(.92),
            ),
          ),
        ),
        const SizedBox(width: 16),
        SizedBox(
          width: 46,
          child: Text(
            percent,
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 12,
              color: Colors.white.withOpacity(.20),
            ),
          ),
        ),
      ],
    );
  }
}

class _RegistrationTrendCard extends StatelessWidget {
  const _RegistrationTrendCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 680,
      height: 350,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      decoration: BoxDecoration(
        color: const Color(0xFF111214),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(.04)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Registration Trend',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '4,218',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'this month',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: Colors.white.withOpacity(.20),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF183B24),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '+16%',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontSize: 10,
                                color: const Color(0xFF55E88A),
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Text(
                'Last 9 months',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  color: Colors.white.withOpacity(.20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Expanded(child: _TrendChart()),
        ],
      ),
    );
  }
}

class _TrendChart extends StatelessWidget {
  const _TrendChart();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LineChartPainter(
        lineColor: Theme.of(context).colorScheme.primary,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(40, 12, 12, 4),
        child: Column(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      _AxisText('3200'),
                      _AxisText('2400'),
                      _AxisText('1600'),
                      _AxisText('800'),
                      _AxisText('0'),
                    ],
                  ),
                  const Expanded(child: SizedBox()),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _MonthText('Jul'),
                _MonthText('Aug'),
                _MonthText('Sep'),
                _MonthText('Oct'),
                _MonthText('Nov'),
                _MonthText('Dec'),
                _MonthText('Jan'),
                _MonthText('Feb'),
                _MonthText('Mar'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AxisText extends StatelessWidget {
  final String text;

  const _AxisText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        fontSize: 11,
        color: Colors.white.withOpacity(.18),
      ),
    );
  }
}

class _MonthText extends StatelessWidget {
  final String text;

  const _MonthText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        fontSize: 11,
        color: Colors.white.withOpacity(.18),
      ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const radius = 58.0;
    const stroke = 20.0;

    final rect = Rect.fromCircle(center: center, radius: radius);

    final basePaint = Paint()
      ..color = Colors.white.withOpacity(.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    canvas.drawArc(rect, 0, 6.283, false, basePaint);

    final segments = [
      const _ChartSeg(Color(0xFFB7E533), 0.456),
      const _ChartSeg(Color(0xFF4F86F7), 0.25),
      const _ChartSeg(Color(0xFFF0B44C), 0.169),
      const _ChartSeg(Color(0xFFE84D8A), 0.125),
    ];

    double start = -1.5708;

    for (final item in segments) {
      final paint = Paint()
        ..color = item.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt;

      final sweep = 6.283 * item.value;
      canvas.drawArc(rect, start, sweep, false, paint);
      start += sweep + 0.04;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ChartSeg {
  final Color color;
  final double value;

  const _ChartSeg(this.color, this.value);
}

class _LineChartPainter extends CustomPainter {
  final Color lineColor;

  _LineChartPainter({required this.lineColor});

  @override
  void paint(Canvas canvas, Size size) {
    final chartLeft = 24.0;
    final chartRight = size.width - 6;
    final chartTop = 10.0;
    final chartBottom = size.height - 24;

    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(.04)
      ..strokeWidth = 1;

    for (int i = 0; i < 4; i++) {
      final y = chartTop + ((chartBottom - chartTop) / 4) * i;
      canvas.drawLine(Offset(chartLeft, y), Offset(chartRight, y), gridPaint);
    }

    final linePath = Path();
    linePath.moveTo(chartLeft + 0, chartBottom - 78);
    linePath.cubicTo(
      chartLeft + 34,
      chartBottom - 108,
      chartLeft + 60,
      chartBottom - 92,
      chartLeft + 96,
      chartBottom - 100,
    );
    linePath.cubicTo(
      chartLeft + 126,
      chartBottom - 114,
      chartLeft + 148,
      chartBottom - 56,
      chartLeft + 184,
      chartBottom - 64,
    );
    linePath.cubicTo(
      chartLeft + 214,
      chartBottom - 70,
      chartLeft + 238,
      chartBottom - 30,
      chartLeft + 274,
      chartBottom - 20,
    );
    linePath.cubicTo(
      chartLeft + 308,
      chartBottom - 10,
      chartLeft + 344,
      chartBottom - 8,
      chartRight - 12,
      chartBottom - 48,
    );

    final fillPath = Path.from(linePath)
      ..lineTo(chartRight - 12, chartBottom)
      ..lineTo(chartLeft, chartBottom)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [lineColor.withOpacity(.22), lineColor.withOpacity(.02)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawPath(linePath, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
