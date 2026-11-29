import 'package:material_ui/material_ui.dart';

class IncomeSpentBarItem extends StatelessWidget {
  final Color incomeColor;
  final Color spentColor;
  final double incomeHeight;
  final double spentHeight;
  final String label;
  final double labelOpacity;
  final double maxBarHeight;
  final double barWidth;

  const IncomeSpentBarItem({
    super.key,
    required this.incomeColor,
    required this.spentColor,
    required this.incomeHeight,
    required this.spentHeight,
    required this.label,
    this.labelOpacity = 0.7,
    this.maxBarHeight = 80.0,
    this.barWidth = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final mainTextColor = textTheme.bodyLarge?.color ?? Theme.of(context).colorScheme.onSurface;

    final clampedIncome = incomeHeight.clamp(0.0, 100.0) / 100.0;
    final clampedSpent = spentHeight.clamp(0.0, 100.0) / 100.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: maxBarHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: barWidth,
                height: maxBarHeight * clampedIncome,
                decoration: BoxDecoration(
                  color: incomeColor,
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
              const SizedBox(width: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: barWidth,
                height: maxBarHeight * clampedSpent,
                decoration: BoxDecoration(
                  color: spentColor,
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Opacity(
          opacity: labelOpacity,
          child: Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              fontSize: 9.5,
              fontWeight: FontWeight.normal,
              color: mainTextColor,
            ),
          ),
        ),
      ],
    );
  }
}
