import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../app_utils/app_consts.dart';
import '../../app_utils/app_utils.dart';
import '../../widgets/controls_container.dart';
import '../../widgets/quick_action.dart';
import '../authentication/authentication_view_model.dart';

class CardsScreen extends StatefulWidget {
  final String cardNumberLast4;
  final String cardExpiration;
  final double spentAmount;
  final double limitAmount;

  const CardsScreen({
    super.key,
    this.cardNumberLast4 = '4289',
    this.cardExpiration = '12/28',
    this.spentAmount = 1140.0,
    this.limitAmount = 3000.0,
  });

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  bool _isCardFrozen = false;
  bool _onlinePayments = true;
  bool _contactless = true;
  bool _atmWithdrawals = true;

  String _formatObscuredCardNumber(String last4) {
    return '****  ****  ****  $last4';
  }

  String _formatCurrency(double amount) {
    final str = amount.toStringAsFixed(0);
    final reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return str.replaceAllMapped(reg, (Match m) => '${m[1]},');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mainTextColor = textTheme.bodyLarge?.color ?? colorScheme.onSurface;
    final disabledColor = Theme.of(context).disabledColor;
    final user = context.watch<AuthenticationViewModel>().currentUser;
    final userName = (user != null && user.accountName.isNotEmpty)
        ? user.accountName
        : 'John Doe';
    final scaffoldPadding = getWidth(context, 20.0);

    final double progress = (widget.spentAmount / widget.limitAmount).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(scaffoldPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Cards',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Add card selected'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(50),
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: colorScheme.surface,
                      child: Icon(
                        Icons.add,
                        color: mainTextColor,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: getHeight(context, 16)),

              // 2. Action Color Card Container
              Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Paylense card',
                          style: textTheme.bodyMedium?.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onPrimary,
                          ),
                        ),
                        CircleAvatar(
                          radius: 14,
                          backgroundColor: colorScheme.onPrimary,
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: SvgPicture(
                              SvgAssetLoader(
                                !isDark ? AppConsts.logoDark : AppConsts.logoLight,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      _formatObscuredCardNumber(widget.cardNumberLast4),
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onPrimary,
                        letterSpacing: 2.0,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          userName,
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onPrimary,
                          ),
                        ),
                        Text(
                          widget.cardExpiration,
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: getHeight(context, 20)),

              // 3. Row with 4 Quick Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  QuickAction(
                    title: _isCardFrozen ? 'Unfreeze' : 'Freeze',
                    icon: _isCardFrozen ? Icons.lock_open_rounded : Icons.ac_unit_rounded,
                    onTap: () {
                      setState(() {
                        _isCardFrozen = !_isCardFrozen;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            _isCardFrozen ? 'Card frozen' : 'Card unfrozen',
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                  QuickAction(
                    title: 'Details',
                    icon: Icons.visibility_outlined,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Card details selected'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                  QuickAction(
                    title: 'Limits',
                    icon: Icons.tune_rounded,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Card limits selected'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                  QuickAction(
                    title: 'More',
                    icon: Icons.settings_outlined,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('More settings selected'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: getHeight(context, 20)),

              // 4. Reusable Controls Container
              ControlsContainer(
                children: [
                  SwitchListTile(
                    visualDensity: VisualDensity.compact,
                    title: Text(
                      'Online payments',
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: mainTextColor,
                      ),
                    ),
                    subtitle: Text(
                      'Shop on websites and apps',
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: disabledColor,
                      ),
                    ),
                    value: _onlinePayments,
                    activeTrackColor: colorScheme.primary,
                    onChanged: (val) {
                      setState(() {
                        _onlinePayments = val;
                      });
                    },
                  ),
                  SwitchListTile(
                    visualDensity: VisualDensity.compact,
                    title: Text(
                      'Contactless',
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: mainTextColor,
                      ),
                    ),
                    subtitle: Text(
                      'Tap to pay in stores',
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: disabledColor,
                      ),
                    ),
                    value: _contactless,
                    activeTrackColor: colorScheme.primary,
                    onChanged: (val) {
                      setState(() {
                        _contactless = val;
                      });
                    },
                  ),
                  SwitchListTile(
                    visualDensity: VisualDensity.compact,
                    title: Text(
                      'ATM withdrawals',
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: mainTextColor,
                      ),
                    ),
                    subtitle: Text(
                      'Cash from any ATM',
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: disabledColor,
                      ),
                    ),
                    value: _atmWithdrawals,
                    activeTrackColor: colorScheme.primary,
                    onChanged: (val) {
                      setState(() {
                        _atmWithdrawals = val;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: getHeight(context, 16)),

              // 5. Monthly Spending Limit Container
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Monthly spending limit',
                          style: textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: mainTextColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Edit monthly limit'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Text(
                            'Edit',
                            style: textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6.0,
                        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                        valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '\$${_formatCurrency(widget.spentAmount)} spent',
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.normal,
                            color: mainTextColor.withAlpha(204),
                          ),
                        ),
                        Text(
                          'of \$${_formatCurrency(widget.limitAmount)}',
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.normal,
                            color: mainTextColor.withAlpha(204),
                          ),
                        ),
                      ],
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
