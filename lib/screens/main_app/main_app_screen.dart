import 'package:material_ui/material_ui.dart';
import '../../app_utils/app_utils.dart';
import '../../widgets/nav_bar.dart';
import '../analytics/analytics_screen.dart';
import '../cards/cards_screen.dart';
import '../home/home_screen.dart';

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    AnalyticsScreen(),
    _PlaceholderTab(
      title: 'Send Money',
      icon: Icons.bar_chart_outlined,
    ),
    CardsScreen(),
    _PlaceholderTab(
      title: 'Settings',
      icon: Icons.person_outline,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavBar(
        margin: EdgeInsets.all(getWidth(context, 22.0)),
        padding: EdgeInsets.symmetric(vertical: getHeight(context, 10), horizontal: getWidth(context, 27)),
        height: getHeight(context, 56),
        children: [
          NavBarItem(
            isSelected: _currentIndex == 0,
            icon: Icons.home_outlined,
            unselectedIcon: Icons.home_outlined,
            onTap: () => setState(() => _currentIndex = 0),
          ),
          NavBarItem(
            isSelected: _currentIndex == 1,
            icon: Icons.bar_chart_rounded,
            unselectedIcon: Icons.bar_chart_rounded,
            onTap: () => setState(() => _currentIndex = 1),
          ),
          NavBarItem(
            isSelected: _currentIndex == 2,
            icon: Icons.arrow_outward_rounded,
            unselectedIcon: Icons.arrow_outward_rounded,
            onTap: () => setState(() => _currentIndex = 2),
          ),
          NavBarItem(
            isSelected: _currentIndex == 3,
            icon: Icons.credit_card_rounded,
            unselectedIcon: Icons.credit_card_rounded,
            onTap: () => setState(() => _currentIndex = 3),
          ),
          NavBarItem(
            isSelected: _currentIndex == 4,
            icon: Icons.settings_outlined,
            unselectedIcon: Icons.settings_outlined,
            onTap: () => setState(() => _currentIndex = 4),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  final String title;
  final IconData icon;

  const _PlaceholderTab({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: colorScheme.surface,
              child: Icon(
                icon,
                size: 36,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Coming Soon',
              style: textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).disabledColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
