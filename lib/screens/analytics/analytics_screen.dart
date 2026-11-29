import 'package:material_ui/material_ui.dart';
import '../../app_utils/app_colors.dart';
import '../../app_utils/app_utils.dart';
import '../../widgets/category_pie_chart.dart';
import '../../widgets/income_spent_bar_item.dart';

class AnalyticsData {
  final String periodName;
  final String spentValue;
  final String incomeValue;
  final String trendText;
  final String totalCategorySpent;
  final List<String> categoryNames;
  final List<double> categoryPercentages;
  final List<String> categoryAmounts;
  final List<Color> categoryColors;
  final List<String> barLabels;
  final List<double> barIncomeHeights;
  final List<double> barSpentHeights;

  const AnalyticsData({
    required this.periodName,
    required this.spentValue,
    required this.incomeValue,
    required this.trendText,
    required this.totalCategorySpent,
    required this.categoryNames,
    required this.categoryPercentages,
    required this.categoryAmounts,
    required this.categoryColors,
    required this.barLabels,
    required this.barIncomeHeights,
    required this.barSpentHeights,
  });
}

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int _selectedPeriodIndex = 0;

  final List<AnalyticsData> _analyticsDatasets = const [
    // 0: Week Data
    AnalyticsData(
      periodName: 'Week',
      spentValue: '\$680.50',
      incomeValue: '\$1,200.00',
      trendText: '+8.4% income growth compared to last week',
      totalCategorySpent: '\$680.50',
      categoryNames: ['Food & Drinks', 'Shopping', 'Bills', 'Transport', 'Others'],
      categoryPercentages: [35, 25, 20, 12, 8],
      categoryAmounts: ['\$238.17', '\$170.12', '\$136.10', '\$81.66', '\$54.45'],
      categoryColors: [
        Color(0xFF95FF00),
        Color(0xFF4C8DFF),
        Color(0xFFFFB020),
        Color(0xFFFF5A5F),
        Color(0xFFB062FF),
      ],
      barLabels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
      barIncomeHeights: [45, 60, 80, 50, 90, 30, 40],
      barSpentHeights: [30, 40, 65, 35, 70, 50, 25],
    ),
    // 1: Month Data
    AnalyticsData(
      periodName: 'Month',
      spentValue: '\$2,850.00',
      incomeValue: '\$4,500.00',
      trendText: '+12.5% income growth compared to last month',
      totalCategorySpent: '\$2,850.00',
      categoryNames: ['Housing', 'Food & Groceries', 'Shopping', 'Utilities', 'Entertainment'],
      categoryPercentages: [40, 22, 18, 12, 8],
      categoryAmounts: ['\$1,140.00', '\$627.00', '\$513.00', '\$342.00', '\$228.00'],
      categoryColors: [
        Color(0xFF95FF00),
        Color(0xFF4C8DFF),
        Color(0xFFFFB020),
        Color(0xFFFF5A5F),
        Color(0xFFB062FF),
      ],
      barLabels: ['W1', 'W2', 'W3', 'W4'],
      barIncomeHeights: [70, 85, 60, 95],
      barSpentHeights: [45, 60, 50, 75],
    ),
    // 2: Year Data
    AnalyticsData(
      periodName: 'Year',
      spentValue: '\$32,400.00',
      incomeValue: '\$54,000.00',
      trendText: '+15.2% income growth compared to last year',
      totalCategorySpent: '\$32,400.00',
      categoryNames: ['Rent & Loans', 'Investments', 'Travel', 'Utilities', 'Misc'],
      categoryPercentages: [38, 26, 16, 12, 8],
      categoryAmounts: ['\$12,312.00', '\$8,424.00', '\$5,184.00', '\$3,888.00', '\$2,592.00'],
      categoryColors: [
        Color(0xFF95FF00),
        Color(0xFF4C8DFF),
        Color(0xFFFFB020),
        Color(0xFFFF5A5F),
        Color(0xFFB062FF),
      ],
      barLabels: ['Q1', 'Q2', 'Q3', 'Q4'],
      barIncomeHeights: [80, 90, 75, 100],
      barSpentHeights: [55, 65, 50, 70],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final mainTextColor = textTheme.bodyLarge?.color ?? colorScheme.onSurface;
    final scaffoldPadding = getWidth(context, 20.0);
    final data = _analyticsDatasets[_selectedPeriodIndex];

    final Color incomeBarColor = colorScheme.primary;
    final Color spentBarColor = AppColors.disabled;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(scaffoldPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Top Row: Title & Calendar Circle Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Analytics',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Calendar filter selected'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(50),
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: colorScheme.surface,
                      child: Icon(
                        Icons.calendar_month_outlined,
                        color: mainTextColor,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: getHeight(context, 16)),

              // 2. 3 Time Filter Buttons inside a Row (week, month, year)
              Row(
                children: List.generate(3, (index) {
                  final periodLabels = ['Week', 'Month', 'Year'];
                  final isSelected = _selectedPeriodIndex == index;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: index == 1 ? 6.0 : 0.0,
                      ),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedPeriodIndex = index;
                          });
                        },
                        borderRadius: BorderRadius.circular(50),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? colorScheme.primary
                                : colorScheme.surface,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Center(
                            child: Text(
                              periodLabels[index],
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : mainTextColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: getHeight(context, 16)),

              // 3. Row with 2 Identical Elements (Total Spent & Total Income)
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Spent',
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.normal,
                              color: mainTextColor.withAlpha(178),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            data.spentValue,
                            style: textTheme.titleLarge?.copyWith(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: getWidth(context, 12)),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Income',
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.normal,
                              color: mainTextColor.withAlpha(178),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            data.incomeValue,
                            style: textTheme.titleLarge?.copyWith(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: getHeight(context, 12)),

              // 4. Container taking full screen width (Trend indicator)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: colorScheme.primary.withAlpha(38),
                      child: Icon(
                        Icons.arrow_upward_rounded,
                        color: colorScheme.primary,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        data.trendText,
                        style: textTheme.bodyMedium?.copyWith(
                          fontSize: 12,
                          color: mainTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: getHeight(context, 16)),

              // 5. "Spending by category" Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Spending by category',
                      style: textTheme.titleMedium?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: mainTextColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        CategoryPieChart(
                          percentages: data.categoryPercentages,
                          colors: data.categoryColors,
                          centerNumber: data.totalCategorySpent,
                          centerLabel: 'Total',
                          size: 120,
                          strokeWidth: 12,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(
                              data.categoryNames.length,
                              (index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 3.0,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: data.categoryColors[index],
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          data.categoryNames[index],
                                          style: textTheme.bodySmall?.copyWith(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: mainTextColor,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        data.categoryAmounts[index],
                                        style: textTheme.bodySmall?.copyWith(
                                          fontSize: 11,
                                          color: mainTextColor.withAlpha(178),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: getHeight(context, 16)),

              // 6. "Income vs spent" Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row 1: Title + Spacer + 2 Legend items
                    Row(
                      children: [
                        Text(
                          'Income vs spent',
                          style: textTheme.titleMedium?.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: mainTextColor,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: incomeBarColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Income',
                              style: textTheme.bodySmall?.copyWith(
                                fontSize: 10,
                                color: mainTextColor,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: spentBarColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Spent',
                              style: textTheme.bodySmall?.copyWith(
                                fontSize: 10,
                                color: mainTextColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Row 2: List of IncomeSpentBarItem elements
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(
                        data.barLabels.length,
                        (index) {
                          return IncomeSpentBarItem(
                            incomeColor: incomeBarColor,
                            spentColor: spentBarColor,
                            incomeHeight: data.barIncomeHeights[index],
                            spentHeight: data.barSpentHeights[index],
                            label: data.barLabels[index],
                            labelOpacity: 0.7,
                            maxBarHeight: 80,
                            barWidth: 8,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
