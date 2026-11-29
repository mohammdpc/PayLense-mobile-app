import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

class AppStyles {
  static TextStyle amountHero = TextStyle(fontSize: 44, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle amountLarge = TextStyle(fontSize: 40, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle transactionAmount = TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle balance = TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle authTitle = TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle successTitle = TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle otpDigit = TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle wordmark = TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle setupCodeDigit = TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle tabTitle = TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle avatarInitial = TextStyle(fontSize: 17.6, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle avatarInitialOnLight = TextStyle(fontSize: 17.6, fontWeight: FontWeight.w700, color: AppColors.onAction);
  static TextStyle cardNumber = TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.onAction);
  static TextStyle statValue = TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle statValuePositive = TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.action);
  static TextStyle screenTitle = TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.mainText);
  
  // Alpha variations on mainText
  static TextStyle screenHeaderLabel = TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.9));
  static TextStyle itemTitleLarge = TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle avatarInitialSmall = TextStyle(fontSize: 14.4, fontWeight: FontWeight.w700, color: AppColors.onAction);
  static TextStyle buttonPrimary = TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.onAction);
  static TextStyle amountAccent = TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.action);
  static TextStyle sectionTitle = TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle quickAmount = TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.85));
  static TextStyle subtitle = TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.mainText.withValues(alpha: 0.75));
  static TextStyle disabledButtonLabel = TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.5));
  
  static TextStyle logoutButton = TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.onAction);
  static TextStyle verifiedTitle = TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle cardLabel = TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.onAction);
  static TextStyle amountPositiveLarge = TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.action);
  static TextStyle buttonSecondary = TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle stepTitle = TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle bodyLarge = TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.mainText);
  static TextStyle bodyDimmed = TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.8));
  static TextStyle statLabel = TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.mainText.withValues(alpha: 0.8));
  
  static TextStyle checkboxLabel = TextStyle(fontSize: 12.5, fontWeight: FontWeight.w400, color: AppColors.mainText);
  static TextStyle shortcutLabel = TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.9));
  static TextStyle amountPositive = TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.action);
  static TextStyle itemTitle = TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.mainText);
  
  static TextStyle body = TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.mainText);
  static TextStyle placeholder = TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.5));
  static TextStyle tipText = TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.6));
  static TextStyle ruleUnmet = TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.65));
  static TextStyle detailLabel = TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.mainText.withValues(alpha: 0.7));
  static TextStyle keypadKey = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.onAction);
  static TextStyle link = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.action);
  static TextStyle statusBarLabel = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.mainText);
  
  static TextStyle bodySmall = TextStyle(fontSize: 11.5, fontWeight: FontWeight.w400, color: AppColors.mainText);
  static TextStyle timeAgo = TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.65));
  static TextStyle linkSmall = TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.action);
  static TextStyle chipLabel = TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.mainText);
  static TextStyle periodTab = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.85));
  
  static TextStyle listItem = TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.mainText);
  static TextStyle cardHolder = TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.onAction);
  static TextStyle tabActive = TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.action);
  static TextStyle tabLabel = TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.mainText);
  
  static TextStyle caption = TextStyle(fontSize: 10.5, fontWeight: FontWeight.w400, color: AppColors.mainText);
  static TextStyle captionLabel = TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.75));
  static TextStyle captionMuted = TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.7));
  static TextStyle captionSoft = TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.8));
  static TextStyle helperText = TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.7));
  static TextStyle filterActive = TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.action);
  static TextStyle filterLabel = TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.85));
  
  static TextStyle fieldLabel = TextStyle(fontSize: 10, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.75));
  static TextStyle contactName = TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.9));
  
  static TextStyle metaText = TextStyle(fontSize: 9.5, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.7));
  static TextStyle chartLabel = TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.75));
  
  static TextStyle sectionOverline = TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.mainText.withValues(alpha: 0.7));
  static TextStyle captionTiny = TextStyle(fontSize: 8.5, fontWeight: FontWeight.w400, color: AppColors.mainText.withValues(alpha: 0.7));
  static TextStyle statusChip = TextStyle(fontSize: 8.5, fontWeight: FontWeight.w700, color: AppColors.onAction);
}
