// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'باي لينس';

  @override
  String get welcomeBack => 'مرحباً بعودتك';

  @override
  String get loginSubtitle => 'قم بتسجيل الدخول إلى حساب باي لينس الخاص بك.';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get signUpSubtitle => 'يستغرق الأمر حوالي دقيقة واحدة.';

  @override
  String get resetPassword => 'إعادة ضبط كلمة المرور';

  @override
  String get resetPasswordSubtitle =>
      'أدخل بريدك الإلكتروني لتلقي تعليمات إعادة ضبط كلمة المرور';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get enterEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get pleaseEnterEmail => 'الرجاء إدخال البريد الإلكتروني';

  @override
  String get pleaseEnterValidEmail => 'الرجاء إدخال عنوان بريد إلكتروني صالح';

  @override
  String get password => 'كلمة المرور';

  @override
  String get enterPassword => 'أدخل كلمة المرور';

  @override
  String get pleaseEnterPassword => 'الرجاء إدخال كلمة المرور';

  @override
  String get passwordMinLength => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get confirmPasswordMinLength =>
      'يجب أن تكون كلمة المرور 8 أحرف على الأقل';

  @override
  String get show => 'إظهار';

  @override
  String get hide => 'إخفاء';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get enterFullName => 'أدخل اسمك الكامل';

  @override
  String get pleaseEnterFullName => 'الرجاء إدخال اسمك الكامل';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get enterPhoneNumber => 'أدخل رقم هاتفك';

  @override
  String get pleaseEnterPhoneNumber => 'الرجاء إدخال رقم الهاتف';

  @override
  String get incorrectPhoneNumber => 'رقم الهاتف غير صحيح';

  @override
  String get passwordStrength => 'قوة كلمة المرور';

  @override
  String get weak => 'ضعيفة';

  @override
  String get medium => 'متوسطة';

  @override
  String get strong => 'قوية';

  @override
  String get veryStrong => 'قوية جداً';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get rememberMe => 'تذكرني';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get or => 'أو';

  @override
  String get continueWithGoogle => 'المتابعة باستخدام جوجل';

  @override
  String get newToPayLens => 'جديد في باي لينس؟';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get agreeToTerms => 'أوافق على';

  @override
  String get terms => ' الشروط ';

  @override
  String get and => 'و';

  @override
  String get privacyPolicy => ' سياسة الخصوصية';

  @override
  String get totalBalance => 'إجمالي الرصيد';

  @override
  String get incomeThisMonth => 'الدخل هذا الشهر';

  @override
  String get spentThisMonth => 'المصروفات هذا الشهر';

  @override
  String get quickSend => 'إرسال سريع';

  @override
  String get recentTransactions => 'المعاملات الحديثة';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get send => 'إرسال';

  @override
  String get request => 'طلب';

  @override
  String get topUp => 'شحن';

  @override
  String get scan => 'مسح';

  @override
  String get noRecentTransactions => 'لا توجد معاملات حديثة';

  @override
  String get sendResetLink => 'إرسال رابط الإعادة';

  @override
  String get backToSignIn => 'العودة لتسجيل الدخول';

  @override
  String get toggleTheme => 'تغيير المظهر';

  @override
  String get toggleLanguage => 'تغيير اللغة';

  @override
  String get user => 'المستخدم';

  @override
  String get otpVerification => 'رمز التحقق OTP';

  @override
  String get otpSubtitle =>
      'أدخل الرمز المكون من 4 أرقام المرسل إلى بريدك الإلكتروني';

  @override
  String get verify => 'تحقق';

  @override
  String get didNotReceiveCode => 'لم تتلقَ الرمز؟';

  @override
  String get resendCode => 'إعادة إرسال الرمز';
}
