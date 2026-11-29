import 'package:material_ui/material_ui.dart';
import '../screens/authentication/sign_in/sign_in_model_view.dart';
import '../screens/authentication/sign_up/sign_up_model_view.dart';
import '../screens/authentication/forget_password/forget_password_model_view.dart';
import '../screens/authentication/otp_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/main_app/main_app_screen.dart';

class AppRoutes {
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String forgotPassword = '/forgot-password';
  static const String otp = '/otp';
  static const String home = '/home';
  static const String mainApp = '/main-app';

  static Map<String, WidgetBuilder> get routes => {
        signIn: (context) => const SignInScreen(),
        signUp: (context) => const SignUpScreen(),
        forgotPassword: (context) => const ForgotPasswordScreen(),
        otp: (context) => const OtpScreen(),
        home: (context) => const HomeScreen(),
        mainApp: (context) => const MainAppScreen(),
      };
}
