import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> with TickerProviderStateMixin {
  String _selectedPeriod = 'This Week';
  late AnimationController _chartAnimationController;
  late Animation<double> _chartAnimation;

  // Data that changes based on selected period
  final Map<String, Map<String, dynamic>> _periodData = {
    'This Week': {
      'totalIssues': 147,
      'avgResponse': '2.4h',
      'totalChange': '+12%',
      'responseChange': '-8%',
      'chartData': [120, 135, 142, 147, 151, 155, 147],
      'chartLabels': ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
    },
    'This Month': {
      'totalIssues': 197, // +50 from This Week
      'avgResponse': '12.4m', // +10 minutes
      'totalChange': '+18%',
      'responseChange': '-15%',
      'chartData': [180, 185, 190, 192, 195, 197, 200],
      'chartLabels': ['Week 1', 'Week 2', 'Week 3', 'Week 4', 'Week 5', 'Week 6', 'Week 7'],
    },
    'Last 3 Months': {
      'totalIssues': 587,
      'avgResponse': '45.2m',
      'totalChange': '+24%',
      'responseChange': '-20%',
      'chartData': [520, 540, 560, 570, 580, 585, 587],
      'chartLabels': ['Month 1', 'Month 2', 'Month 3', 'Month 4', 'Month 5', 'Month 6', 'Month 7'],
    },
    'This Year': {
      'totalIssues': 2847,
      'avgResponse': '1.8h',
      'totalChange': '+35%',
      'responseChange': '-30%',
      'chartData': [2400, 2500, 2600, 2700, 2750, 2800, 2847],
      'chartLabels': ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
    },
  };

  @override
  void initState() {
    super.initState();
    _chartAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _chartAnimation = CurvedAnimation(
      parent: _chartAnimationController,
      curve: Curves.easeInOutCubic,
    );
    _chartAnimationController.forward();
  }

  @override
  void dispose() {
    _chartAnimationController.dispose();
    super.dispose();
  }

  Map<String, dynamic> get currentData => _periodData[_selectedPeriod]!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPeriodSelector(),
                    const SizedBox(height: 24),
                    _buildOverviewCards(),
                    const SizedBox(height: 24),
                    _buildPerformanceChart(),
                    const SizedBox(height: 24),
                    _buildCategoryBreakdown(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Analytics', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Text('Performance insights', style: TextStyle(color: Colors.grey)),
            ],
          ),
          CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: IconButton(
              icon: const Icon(Icons.refresh, color: Colors.deepPurple),
              onPressed: () {
                _chartAnimationController.reset();
                _chartAnimationController.forward();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Analytics refreshed')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    final periods = ['This Week', 'This Month', 'Last 3 Months', 'This Year'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: periods.map((period) {
          bool isSelected = _selectedPeriod == period;
          return GestureDetector(
            onTap: () {
              setState(() => _selectedPeriod = period);
              _chartAnimationController.reset();
              _chartAnimationController.forward();
            },
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? Colors.deepPurple : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                period,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOverviewCards() {
    return Row(
      children: [
        Expanded(
          child: _buildMetricCard(
              'Total Issues',
              '${currentData['totalIssues']}',
              currentData['totalChange'],
              Colors.blue,
              Icons.trending_up
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildMetricCard(
              'Avg. Response',
              currentData['avgResponse'],
              currentData['responseChange'],
              Colors.green,
              Icons.schedule
          ),
        ),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, String change, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(icon, color: color, size: 20),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Row(
            children: [
              Icon(
                change.startsWith('+') ? Icons.arrow_upward : Icons.arrow_downward,
                size: 14,
                color: change.startsWith('+') ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 2),
              Text(
                  change,
                  style: TextStyle(
                      color: change.startsWith('+') ? Colors.green : Colors.red,
                      fontWeight: FontWeight.w500,
                      fontSize: 13
                  )
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceChart() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Issue Resolution Trend', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.trending_up, color: Colors.green, size: 14),
                    SizedBox(width: 4),
                    Text('Trending Up', style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 140,
            child: AnimatedBuilder(
              animation: _chartAnimation,
              builder: (context, child) {
                return CustomPaint(
                  size: const Size(double.infinity, 140),
                  painter: LineChartPainter(
                    data: List<int>.from(currentData['chartData']),
                    labels: List<String>.from(currentData['chartLabels']),
                    animationValue: _chartAnimation.value,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBreakdown() {
    final categories = [
      {'name': 'Roads & Infrastructure', 'count': '45', 'color': Colors.red},
      {'name': 'Waste Management', 'count': '32', 'color': Colors.green},
      {'name': 'Utilities', 'count': '28', 'color': Colors.blue},
      {'name': 'Public Safety', 'count': '23', 'color': Colors.orange},
      {'name': 'Others', 'count': '19', 'color': Colors.purple},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Issues by Category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ...categories.map((category) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: category['color'] as Color,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    category['name'] as String,
                    style: const TextStyle(fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  category['count'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

class LineChartPainter extends CustomPainter {
  final List<int> data;
  final List<String> labels;
  final double animationValue;

  LineChartPainter({
    required this.data,
    required this.labels,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty || size.width <= 0 || size.height <= 0) return;

    final paint = Paint()
      ..color = Colors.deepPurple
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final gridPaint = Paint()
      ..color = Colors.grey.withOpacity(0.2)
      ..strokeWidth = 0.5;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.deepPurple.withOpacity(0.3),
          Colors.deepPurple.withOpacity(0.05),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final pointPaint = Paint()
      ..color = Colors.deepPurple
      ..style = PaintingStyle.fill;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );

    // Chart area (leave space for labels)
    const chartPadding = 40.0;
    const bottomPadding = 30.0;
    final chartWidth = size.width - (chartPadding * 2);
    final chartHeight = size.height - chartPadding - bottomPadding;

    if (chartWidth <= 0 || chartHeight <= 0) return;

    final minValue = data.reduce(math.min).toDouble();
    final maxValue = data.reduce(math.max).toDouble();
    final valueRange = maxValue - minValue;

    if (valueRange == 0) return;

    // Draw horizontal grid lines
    for (int i = 0; i <= 4; i++) {
      final y = chartPadding + (chartHeight / 4) * i;
      canvas.drawLine(
        Offset(chartPadding, y),
        Offset(size.width - chartPadding, y),
        gridPaint,
      );
    }

    // Calculate points
    final points = <Offset>[];
    final animatedData = <double>[];

    for (int i = 0; i < data.length; i++) {
      final x = chartPadding + (i / (data.length - 1)) * chartWidth;
      final normalizedValue = (data[i] - minValue) / valueRange;
      final targetY = chartPadding + chartHeight - (normalizedValue * chartHeight);

      // Animate from bottom to actual position
      final startY = chartPadding + chartHeight;
      final animatedY = startY + (targetY - startY) * animationValue;

      points.add(Offset(x, animatedY));
      animatedData.add(minValue + (data[i] - minValue) * animationValue);
    }

    if (points.isEmpty) return;

    // Create paths
    final linePath = Path();
    final fillPath = Path();

    // Line path
    linePath.moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final cp1x = points[i - 1].dx + (points[i].dx - points[i - 1].dx) * 0.5;
      final cp1y = points[i - 1].dy;
      final cp2x = points[i].dx - (points[i].dx - points[i - 1].dx) * 0.5;
      final cp2y = points[i].dy;

      linePath.cubicTo(cp1x, cp1y, cp2x, cp2y, points[i].dx, points[i].dy);
    }

    // Fill path
    fillPath.moveTo(points.first.dx, chartPadding + chartHeight);
    fillPath.lineTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final cp1x = points[i - 1].dx + (points[i].dx - points[i - 1].dx) * 0.5;
      final cp1y = points[i - 1].dy;
      final cp2x = points[i].dx - (points[i].dx - points[i - 1].dx) * 0.5;
      final cp2y = points[i].dy;

      fillPath.cubicTo(cp1x, cp1y, cp2x, cp2y, points[i].dx, points[i].dy);
    }
    fillPath.lineTo(points.last.dx, chartPadding + chartHeight);
    fillPath.close();

    // Draw fill area
    canvas.drawPath(fillPath, fillPaint);

    // Draw line
    canvas.drawPath(linePath, paint);

    // Draw points and labels
    for (int i = 0; i < points.length; i++) {
      final point = points[i];

      // Draw point
      canvas.drawCircle(point, 4 * animationValue, pointPaint);
      canvas.drawCircle(point, 3 * animationValue, Paint()..color = Colors.white);

      // Draw value labels on points
      if (animationValue > 0.7) {
        textPainter.text = TextSpan(
          text: '${animatedData[i].round()}',
          style: const TextStyle(
            color: Colors.deepPurple,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(point.dx - textPainter.width / 2, point.dy - textPainter.height - 8),
        );
      }

      // Draw x-axis labels
      if (i < labels.length) {
        textPainter.text = TextSpan(
          text: labels[i],
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(point.dx - textPainter.width / 2, size.height - bottomPadding + 5),
        );
      }
    }

    // Draw y-axis value labels
    for (int i = 0; i <= 4; i++) {
      final value = minValue + (valueRange / 4) * (4 - i);
      final y = chartPadding + (chartHeight / 4) * i;

      textPainter.text = TextSpan(
        text: '${value.round()}',
        style: TextStyle(
          color: Colors.grey.shade600,
          fontSize: 10,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(5, y - textPainter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
