import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'package:paylens/app_utils/app_consts.dart';
import 'package:paylens/app_utils/app_colors.dart';
import 'package:paylens/cubits/app_settings_cubit.dart';
import 'package:paylens/l10n/app_localizations.dart';
import 'package:paylens/screens/authentication/authentication_view_model.dart';
import 'package:paylens/widgets/auth_screen_layout.dart';
import 'package:paylens/widgets/notification_bar.dart';
import 'package:paylens/widgets/password_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneNumberController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  int _passwordStrength = 0;
  bool termsConditionsAgreement = false;
  final List<Color> _passwordStrengthColors = [
    AppColors.error,
    AppColors.alert,
    AppColors.action,
  ];

  @override
  void initState() {
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneNumberController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneNumberController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  void _passwordStrengthLevel(String v) {
    if (v.isEmpty) {
      setState(() {
        _passwordStrength = 0;
      });
      return;
    }

    final bool hasLowercase = RegExp(r'[a-z]').hasMatch(v);
    final bool hasUppercase = RegExp(r'[A-Z]').hasMatch(v);
    final bool hasDigits = RegExp(r'[0-9]').hasMatch(v);
    final bool hasSpecial = RegExp(r'[!@#$%^&*(),.?":{}|<>\-_=+]').hasMatch(v);
    final bool isLongEnough = v.length >= 8;

    int score = 0;
    if (isLongEnough) score++;
    if (hasLowercase && hasUppercase) score++;
    if (hasDigits) score++;
    if (hasSpecial) score++;

    int strength;
    if (score <= 1) {
      strength = 0;
    } else if (score == 2) {
      strength = 1;
    } else if (score == 3) {
      strength = 2;
    } else {
      strength = 3;
    }

    setState(() {
      _passwordStrength = strength;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final Size screenSize = MediaQuery.sizeOf(context);
    final List<String> passwordStrengthLevels = [
      l10n.weak,
      l10n.medium,
      l10n.strong,
      l10n.veryStrong,
    ];

    return BlocConsumer<AuthenticationViewModel, AuthenticationState>(
      listener: (context, state) {
        if (state is AuthenticationSuccess) {
          NotificationBar.show(
            context,
            message: state.message,
            color: Theme.of(context).colorScheme.primary,
          );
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
                      Text(
                        l10n.appTitle,
                        style: textTheme.titleLarge,
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      context.read<AppSettingsCubit>().toggleLocale();
                    },
                    icon: const Icon(Icons.language),
                    tooltip: l10n.toggleLanguage,
                  ),
                ],
              ),
              SizedBox(height: screenSize.height / 20.0),
              Text(
                l10n.createAccount,
                style: textTheme.headlineMedium,
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.signUpSubtitle,
                style: textTheme.bodyLarge,
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 32),
              Text(l10n.fullName, style: textTheme.labelSmall),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nameController,
                style: textTheme.bodyLarge,
                decoration: InputDecoration(
                  hintText: l10n.enterFullName,
                ),
                onEditingComplete: () => primaryFocus?.nextFocus(),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.pleaseEnterFullName;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Text(l10n.email, style: textTheme.labelSmall),
              const SizedBox(height: 6),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: textTheme.bodyLarge,
                decoration: InputDecoration(
                  hintText: l10n.enterEmail,
                ),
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
              Text(l10n.phoneNumber, style: textTheme.labelSmall),
              const SizedBox(height: 6),
              TextFormField(
                controller: _phoneNumberController,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(11),
                ],
                onEditingComplete: () => primaryFocus?.nextFocus(),
                style: textTheme.bodyLarge,
                decoration: InputDecoration(
                  hintText: l10n.enterPhoneNumber,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Text('20+ | ', style: textTheme.bodyLarge),
                  ),
                  prefixIconConstraints: const BoxConstraints(
                    minHeight: 0,
                    minWidth: 0,
                  ),
                ),
                validator: (value) {
                  if (value == null) {
                    return l10n.pleaseEnterPhoneNumber;
                  } else if ((value.length == 10 &&
                          value[0] == '0') ||
                      value.length != 11) {
                    return l10n.incorrectPhoneNumber;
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
                onChanged: _passwordStrengthLevel,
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                children: List.generate(4, (index) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.015,
                      ),
                      child: Divider(
                        thickness: screenSize.height * 0.004,
                        height: screenSize.height * .017,
                        indent: 0,
                        endIndent: 0,
                        radius: const BorderRadius.all(
                          Radius.circular(50),
                        ),
                        color: _passwordStrength >= index
                            ? _passwordStrengthColors[min(
                                _passwordStrength,
                                _passwordStrengthColors.length - 1,
                              )]
                            : AppColors.mainText,
                      ),
                    ),
                  );
                }),
              ),
              Text(
                '${l10n.passwordStrength}: ${passwordStrengthLevels[_passwordStrength]}',
                style: textTheme.labelSmall,
              ),
              const SizedBox(height: 16),
              Text(l10n.confirmPassword, style: textTheme.labelSmall),
              const SizedBox(height: 6),
              PasswordTextField(
                controller: _confirmPasswordController,
                hintText: l10n.enterPassword,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.pleaseEnterPassword;
                  }
                  if (value.length < 8) {
                    return l10n.confirmPasswordMinLength;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    value: termsConditionsAgreement,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    onChanged: (value) {
                      setState(() {
                        termsConditionsAgreement = value ?? false;
                      });
                    },
                    visualDensity: VisualDensity.compact,
                  ),
                  Text(l10n.agreeToTerms, style: textTheme.bodyLarge),
                  TextButton(
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      minimumSize: WidgetStatePropertyAll(Size.zero),
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.zero,
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      l10n.terms,
                      style: textTheme.labelMedium,
                    ),
                  ),
                  Text(l10n.and, style: textTheme.bodyLarge),
                  TextButton(
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.zero,
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      l10n.privacyPolicy,
                      style: textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          context
                              .read<AuthenticationViewModel>()
                              .signUp(
                                name: _nameController.text.trim(),
                                email: _emailController.text.trim(),
                                phoneNumber: _phoneNumberController
                                    .text
                                    .trim(),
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
                    : Text(l10n.signUp, style: textTheme.labelLarge),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n.alreadyHaveAccount,
                    style: textTheme.bodyLarge,
                  ),
                  TextButton(
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.zero,
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      ' ${l10n.signIn}',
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
