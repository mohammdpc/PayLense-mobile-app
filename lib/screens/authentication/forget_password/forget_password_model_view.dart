import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:paylens/app_utils/app_consts.dart';
import 'package:paylens/cubits/app_settings_cubit.dart';
import 'package:paylens/l10n/app_localizations.dart';
import 'package:paylens/screens/authentication/authentication_view_model.dart';
import 'package:paylens/widgets/notification_bar.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) => RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return BlocConsumer<AuthenticationViewModel, AuthenticationState>(
      listener: (context, state) {
        if (state is AuthenticationSuccess) {
          NotificationBar.show(
            context,
            message: state.message,
            color: Theme.of(context).colorScheme.primary,
          );
        } else if (state is AuthenticationError) {
          NotificationBar.show(context, message: state.message);
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthenticationLoading;

        return Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 48.0,
                    ),
                    child: IntrinsicHeight(
                      child: Form(
                        key: _formKey,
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
                                    context
                                        .read<AppSettingsCubit>()
                                        .toggleLocale();
                                  },
                                  icon: const Icon(Icons.language),
                                  tooltip: l10n.toggleLanguage,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: MediaQuery.sizeOf(context).height / 20.0,
                            ),
                            Text(
                              l10n.resetPassword,
                              style: textTheme.headlineMedium,
                              textAlign: TextAlign.left,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.resetPasswordSubtitle,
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
                              decoration: InputDecoration(
                                hintText: l10n.enterEmail,
                              ),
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
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: isLoading
                                  ? null
                                  : () {
                                      if (_formKey.currentState!.validate()) {
                                        context
                                            .read<AuthenticationViewModel>()
                                            .forgetPassword(
                                              email: _emailController.text
                                                  .trim(),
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
                                  : Text(
                                      l10n.sendResetLink,
                                      style: textTheme.labelLarge,
                                    ),
                            ),
                            const SizedBox(height: 16),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                l10n.backToSignIn,
                                style: textTheme.labelMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
