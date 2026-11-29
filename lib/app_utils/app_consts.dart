import 'package:material_ui/material_ui.dart';

class AppConsts {
  static const String appName = 'PayLense';
  static const String apiBaseUrl = 'https://api.paylense.com'; // Placeholder
  
  // Storage keys, timeout durations, etc.
  static const int apiTimeoutSeconds = 30;

  // Vector Asset Paths
  static const String logoText = 'assets/vectors/Logo-Text.svg';
  static const String logoDark = 'assets/vectors/Logo-dark.svg';
  static const String logoLight = 'assets/vectors/Logo-light.svg';

  // Theme & Locale Notifiers
  static final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);
  static final ValueNotifier<Locale> localeNotifier = ValueNotifier(const Locale('en'));
}
