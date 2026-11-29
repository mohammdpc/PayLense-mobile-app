import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

class CategoryPieChart extends StatelessWidget {
  final List<double> percentages;
  final List<Color> colors;
  final String centerNumber;
  final String centerLabel;
  final double size;
  final double strokeWidth;

  const CategoryPieChart({
    super.key,
    required this.percentages,
    required this.colors,
    required this.centerNumber,
    required this.centerLabel,
    this.size = 130.0,
    this.strokeWidth = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final mainTextColor = textTheme.bodyLarge?.color ?? Theme.of(context).colorScheme.onSurface;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _DonutChartPainter(
              percentages: percentages,
              colors: colors,
              strokeWidth: strokeWidth,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                centerNumber,
                style: textTheme.bodyLarge?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: mainTextColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                centerLabel,
                style: textTheme.bodySmall?.copyWith(
                  fontSize: 8,
                  fontWeight: FontWeight.normal,
                  color: mainTextColor.withAlpha(178),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  final List<double> percentages;
  final List<Color> colors;
  final double strokeWidth;

  _DonutChartPainter({
    required this.percentages,
    required this.colors,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final total = percentages.fold<double>(0.0, (sum, val) => sum + val);
    if (total == 0) return;

    double startAngle = -math.pi / 2;
    const double gapAngle = 0.08;

    for (int i = 0; i < percentages.length; i++) {
      if (percentages[i] <= 0) continue;
      final sweepAngle = (percentages[i] / total) * (2 * math.pi) - gapAngle;
      final color = i < colors.length ? colors[i] : Colors.grey;

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(rect, startAngle + (gapAngle / 2), math.max(0, sweepAngle), false, paint);
      startAngle += (percentages[i] / total) * (2 * math.pi);
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) {
    return oldDelegate.percentages != percentages ||
        oldDelegate.colors != colors ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
