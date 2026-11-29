import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paylens/app_utils/app_routes.dart';
import 'package:paylens/cubits/app_settings_cubit.dart';
import 'package:paylens/l10n/app_localizations.dart';
import 'package:paylens/screens/authentication/authentication_view_model.dart';
import 'package:paylens/widgets/quick_action.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isBalanceVisible = true;

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.sizeOf(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final disabledColor = Theme.of(context).disabledColor;
    final l10n = AppLocalizations.of(context)!;
    final user = context.watch<AuthenticationViewModel>().currentUser;
    final double scaffoldPadding = screenSize.width * (20 / 390);

    final List<dynamic> contacts = [];
    final List<dynamic> history = [];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        centerTitle: false,
        automaticallyImplyLeading: false,
        titleSpacing: scaffoldPadding,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: screenSize.width * (18 / 390) / 2,
              backgroundColor: colorScheme.primary,
              child: Text(
                user != null && user.accountName.isNotEmpty
                    ? user.accountName[0].toUpperCase()
                    : 'U',
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.welcomeBack,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.normal,
                    color: disabledColor,
                  ),
                ),
                Text(
                  user?.accountName ?? l10n.user,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AppSettingsCubit>().toggleLocale();
            },
            icon: const Icon(Icons.language),
            tooltip: l10n.toggleLanguage,
          ),
          IconButton(
            onPressed: () {
              context.read<AuthenticationViewModel>().logout();
              Navigator.pushReplacementNamed(context, AppRoutes.signIn);
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
          ),
          Padding(
            padding: EdgeInsets.only(right: scaffoldPadding),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: colorScheme.surface,
              child: Icon(
                Icons.notifications_none,
                color: colorScheme.onSurface,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(scaffoldPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: screenSize.height * .17,
                padding: EdgeInsets.all(screenSize.width * .04),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.totalBalance,
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.normal,
                            color: disabledColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _isBalanceVisible = !_isBalanceVisible;
                            });
                          },
                          child: Icon(
                            _isBalanceVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: 18,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _isBalanceVisible ? '+\$000' : '••••••',
                      style: textTheme.headlineMedium?.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.incomeThisMonth,
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.normal,
                            color: disabledColor,
                          ),
                        ),
                        Text(
                          l10n.spentThisMonth,
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.normal,
                            color: disabledColor,
                          ),
                        ),
                        const SizedBox(width: 2),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '+\$000',
                          style: textTheme.bodyMedium?.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                        ),
                        Text(
                          '-\$000',
                          style: textTheme.bodyMedium?.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 2),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: screenSize.height * .02,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    QuickAction(
                      title: l10n.send,
                      backgroundColor: colorScheme.primary,
                      icon: Icons.north_east,
                      iconColor: colorScheme.surface,
                    ),
                    QuickAction(
                      title: l10n.request,
                      backgroundColor: colorScheme.surface,
                      icon: Icons.south_west,
                      iconColor: colorScheme.onSurface,
                    ),
                    QuickAction(
                      title: l10n.topUp,
                      backgroundColor: colorScheme.surface,
                      icon: Icons.add,
                      iconColor: colorScheme.onSurface,
                    ),
                    QuickAction(
                      title: l10n.scan,
                      backgroundColor: colorScheme.surface,
                      icon: Icons.qr_code_scanner,
                      iconColor: colorScheme.onSurface,
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.quickSend,
                    style: textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {},
                    child: Text(
                      l10n.seeAll,
                      style: textTheme.labelSmall?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (contacts.isEmpty)
                Align(
                  alignment: Alignment.centerLeft,
                  child: CustomPaint(
                    painter: DashedCirclePainter(
                      color: colorScheme.primary,
                      strokeWidth: 1.0,
                      dashCount: 16,
                    ),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.add,
                        color: colorScheme.primary,
                        size: 24,
                      ),
                    ),
                  ),
                )
              else
                SizedBox(
                  height: 48,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: contacts.length,
                    separatorBuilder: (_, index) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      return CircleAvatar(
                        radius: 24,
                        child: Text('${contacts[index]}'),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.recentTransactions,
                    style: textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {},
                    child: Text(
                      l10n.seeAll,
                      style: textTheme.labelSmall?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (history.isEmpty)
                Text(
                  l10n.noRecentTransactions,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: disabledColor,
                  ),
                )
              else
                Column(
                  children: List.generate(history.length, (index) {
                    return ListTile(
                      title: Text('${history[index]}'),
                    );
                  }),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashedCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final int dashCount;

  DashedCirclePainter({
    required this.color,
    this.strokeWidth = 1.0,
    this.dashCount = 16,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final double radius = size.width / 2;
    final Offset center = Offset(radius, radius);
    final double dashAngle = (2 * math.pi) / dashCount;
    final double gapAngle = dashAngle * 0.35;

    for (int i = 0; i < dashCount; i++) {
      final double startAngle = i * dashAngle;
      final double sweepAngle = dashAngle - gapAngle;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
