import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';
import 'app_styles.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.action,
      primary: AppColors.action,
      secondary: AppColors.surfaces,
      surface: AppColors.surfaces,
      error: AppColors.error,
    ),
    textTheme: TextTheme(
      headlineMedium: AppStyles.authTitle,
      titleLarge: AppStyles.wordmark,
      bodyLarge: AppStyles.bodyLarge,
      bodyMedium: AppStyles.body,
      bodySmall: AppStyles.bodySmall,
      labelLarge: AppStyles.buttonPrimary,
      labelMedium: AppStyles.link,
      labelSmall: AppStyles.fieldLabel,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surfaces,
      foregroundColor: AppColors.mainText,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: AppColors.surfaces,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.action,
        foregroundColor: AppColors.onAction,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.transparent,
        side: BorderSide(color: AppColors.mainText, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      )
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaces,
      hintStyle: AppStyles.bodyLarge.copyWith(color: AppColors.disabled),
      labelStyle: AppStyles.fieldLabel.copyWith(color: AppColors.mainText),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.surfaces),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.surfaces),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.action, width: 2),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.actionDark,
      brightness: Brightness.dark,
      primary: AppColors.actionDark,
      onPrimary: AppColors.onActionDark,
      secondary: AppColors.surfacesDark,
      surface: AppColors.surfacesDark,
      error: AppColors.error,
    ),
    textTheme: lightTheme.textTheme.apply(
      bodyColor: AppColors.mainTextDark,
      displayColor: AppColors.mainTextDark,
    ).copyWith(
      labelMedium: AppStyles.link.copyWith(color: AppColors.actionDark),
      labelLarge: AppStyles.buttonPrimary.copyWith(color: AppColors.onActionDark),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surfacesDark,
      foregroundColor: AppColors.mainTextDark,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: AppColors.surfacesDark,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.actionDark,
        foregroundColor: AppColors.onActionDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          side: BorderSide(color: AppColors.mainTextDark, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        )
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfacesDark,
      hintStyle: AppStyles.bodyLarge.copyWith(color: AppColors.disabledDark),
      labelStyle: AppStyles.fieldLabel.copyWith(color: AppColors.mainTextDark),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.surfacesDark),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.surfacesDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.actionDark, width: 2),
      ),
    ),
  );
}
