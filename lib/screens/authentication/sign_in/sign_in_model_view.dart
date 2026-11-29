import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'package:paylens/app_utils/app_colors.dart';
import 'package:paylens/app_utils/app_routes.dart';
import 'package:paylens/app_utils/app_consts.dart';
import 'package:paylens/cubits/app_settings_cubit.dart';
import 'package:paylens/l10n/app_localizations.dart';
import 'package:paylens/screens/authentication/authentication_view_model.dart';
import 'package:paylens/widgets/auth_screen_layout.dart';
import 'package:paylens/widgets/notification_bar.dart';
import 'package:paylens/widgets/password_text_field.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final mainTextColor =
        textTheme.bodyLarge?.color ??
        (isDark ? AppColors.mainTextDark : AppColors.mainText);

    return BlocConsumer<AuthenticationViewModel, AuthenticationState>(
      listener: (context, state) {
        if (state is AuthenticationSuccess) {
          if (state.user != null) {
            Navigator.pushReplacementNamed(context, AppRoutes.mainApp);
          }
        } else if (state is AuthenticationError) {
          NotificationBar.show(
            context,
            message: state.message,
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthenticationLoading;

        return AuthScreenLayout(
          formKey: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 10.0,
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primary,
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: SvgPicture(
                            SvgAssetLoader(
                              isDark
                                  ? AppConsts.logoDark
                                  : AppConsts.logoLight,
                            ),
                          ),
                        ),
                      ),
                      Text(l10n.appTitle, style: textTheme.titleLarge),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          context
                              .read<AppSettingsCubit>()
                              .toggleLocale();
                        },
                        icon: const Icon(Icons.language),
                        tooltip: l10n.toggleLanguage,
                      ),
                      IconButton(
                        onPressed: () {
                          context
                              .read<AppSettingsCubit>()
                              .toggleTheme();
                        },
                        icon: Icon(
                          isDark ? Icons.light_mode : Icons.dark_mode,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        tooltip: l10n.toggleTheme,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height / 20.0,
              ),
              Text(
                l10n.welcomeBack,
                style: textTheme.headlineMedium,
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.loginSubtitle,
                style: textTheme.bodyLarge,
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 32),
              Text(l10n.email, style: textTheme.labelSmall),
              const SizedBox(height: 6),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: textTheme.bodyLarge,
                decoration: InputDecoration(hintText: l10n.enterEmail),
                onEditingComplete: () => primaryFocus?.nextFocus(),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.pleaseEnterEmail;
                  }
                  if (!_isValidEmail(value.trim())) {
                    return l10n.pleaseEnterValidEmail;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Text(l10n.password, style: textTheme.labelSmall),
              const SizedBox(height: 6),
              PasswordTextField(
                controller: _passwordController,
                hintText: l10n.enterPassword,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.pleaseEnterPassword;
                  }
                  if (value.length < 6) {
                    return l10n.passwordMinLength;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(
                    value: rememberMe,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    onChanged: (value) {
                      setState(() {
                        rememberMe = value ?? true;
                      });
                    },
                    visualDensity: VisualDensity.compact,
                  ),
                  Text(l10n.rememberMe, style: textTheme.bodyLarge),
                  const Spacer(),
                  TextButton(
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.forgotPassword,
                      );
                    },
                    child: Text(
                      l10n.forgotPassword,
                      style: textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          context
                              .read<AuthenticationViewModel>()
                              .signIn(
                                email: _emailController.text.trim(),
                                password: _passwordController.text,
                              );
                        }
                      },
                child: isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : Text(l10n.signIn, style: textTheme.labelLarge),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: mainTextColor.withValues(alpha: 0.3),
                      thickness: 1,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                    ),
                    child: Text(
                      l10n.or,
                      style: textTheme.bodyMedium?.copyWith(
                        color: mainTextColor.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: mainTextColor.withValues(alpha: 0.3),
                      thickness: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  // todo: Implement Continue with Google action
                },
                child: Text(
                  l10n.continueWithGoogle,
                  style: textTheme.labelLarge?.copyWith(
                    color: mainTextColor,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(l10n.newToPayLens, style: textTheme.bodyLarge),
                  TextButton(
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.all(5),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.signUp);
                    },
                    child: Text(
                      l10n.createAccount,
                      style: textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
