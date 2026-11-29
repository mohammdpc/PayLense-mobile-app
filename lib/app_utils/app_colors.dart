import 'package:material_ui/material_ui.dart';

abstract class Pallet {
  Color get surfaces;
  Color get background;
  Color get onAction;
  Color get action;
  Color get mainText;
  Color get disabled;
  Color get error;
  Color get alert;

  Color get surfacesDark;
  Color get backgroundDark;
  Color get onActionDark;
  Color get actionDark;
  Color get mainTextDark;
  Color get disabledDark;
  Color get alertDark;
}

class Pallet0 extends Pallet {
  @override
  Color get surfaces => const Color(0xFF006273);
  @override
  Color get background => const Color(0xFF004B59);
  @override
  Color get onAction => const Color(0xFF0A1F24);
  @override
  Color get action => const Color(0xFF95FF00);
  @override
  Color get mainText => const Color(0xFFE8F4F2);
  @override
  Color get disabled => const Color(0xFF8D8D8D);
  @override
  Color get error => const Color(0xFFFF5A5F);
  @override
  Color get alert => const Color(0xFFFFB020);

  @override
  Color get surfacesDark => const Color(0xFF006273);
  @override
  Color get backgroundDark => const Color(0xFF004B59);
  @override
  Color get onActionDark => const Color(0xFF0A1F24);
  @override
  Color get actionDark => const Color(0xFF95FF00);
  @override
  Color get mainTextDark => const Color(0xFFE8F4F2);
  @override
  Color get disabledDark => const Color(0xFF8D8D8D);
  @override
  Color get alertDark => const Color(0xFFFFB020);
}

class Pallet1 extends Pallet {
  @override
  Color get surfaces => const Color(0xFFFFFFFF);
  @override
  Color get background => const Color(0xFFF7F9FC);
  @override
  Color get onAction => const Color(0xFF0E3875);
  @override
  Color get action => const Color(0xFF1F6FEB);
  @override
  Color get mainText => const Color(0xFF0F1A2B);
  @override
  Color get disabled => const Color(0xFF5B6B82);
  @override
  Color get error => const Color(0xFFFF5A5F);
  @override
  Color get alert => const Color(0xFFF5A623);

  @override
  Color get surfacesDark => const Color(0xFF141D2F);
  @override
  Color get backgroundDark => const Color(0xFF0B1220);
  @override
  Color get onActionDark => const Color(0xFF0A1F3C);
  @override
  Color get actionDark => const Color(0xFF4C8DFF);
  @override
  Color get mainTextDark => const Color(0xFFEAF0FA);
  @override
  Color get disabledDark => const Color(0xFF93A1B8);
  @override
  Color get alertDark => const Color(0xFFFFB84D);
}

class Pallet2 extends Pallet {
  @override
  Color get surfaces => const Color(0xFFFFFFFF);
  @override
  Color get background => const Color(0xFFF5FAF7);
  @override
  Color get onAction => const Color(0xFF062111);
  @override
  Color get action => const Color(0xFF12A150);
  @override
  Color get mainText => const Color(0xFF10231A);
  @override
  Color get disabled => const Color(0xFF587165);
  @override
  Color get error => const Color(0xFFFF5A5F);
  @override
  Color get alert => const Color(0xFFF2B01E);

  @override
  Color get surfacesDark => const Color(0xFF0D2A30);
  @override
  Color get backgroundDark => const Color(0xFF071E22);
  @override
  Color get onActionDark => const Color(0xFF0D383F);
  @override
  Color get actionDark => const Color(0xFFA3E635);
  @override
  Color get mainTextDark => const Color(0xFFE8F4F2);
  @override
  Color get disabledDark => const Color(0xFF8D8D8D);
  @override
  Color get alertDark => const Color(0xFFFFC445);
}

class AppColors {
  static Pallet pallet = Pallet2();
  static Color get surfaces => pallet.surfaces;
  static Color get background => pallet.background;
  static Color get onAction => pallet.onAction;
  static Color get action => pallet.action;
  static Color get mainText => pallet.mainText;
  static Color get disabled => pallet.disabled;
  static Color get error => pallet.error;
  static Color get alert => pallet.alert;
  static Color get surfacesDark => pallet.surfacesDark;
  static Color get backgroundDark => pallet.backgroundDark;
  static Color get onActionDark => pallet.onActionDark;
  static Color get actionDark => pallet.actionDark;
  static Color get mainTextDark => pallet.mainTextDark;
  static Color get disabledDark => pallet.disabledDark;
  static Color get alertDark => pallet.alertDark;
}
