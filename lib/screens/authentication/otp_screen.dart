import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:paylens/app_utils/app_consts.dart';
import 'package:paylens/cubits/app_settings_cubit.dart';
import 'package:paylens/l10n/app_localizations.dart';
import 'package:paylens/widgets/auth_screen_layout.dart';
import 'authentication_view_model.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return BlocConsumer<AuthenticationViewModel, AuthenticationState>(
      listener: (context, state) {
        if (state is AuthenticationSuccess) {
          // Navigate to home or show success message
        }
      },
      builder: (context, state) {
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
                        backgroundColor: colorScheme.primary,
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
                          context.read<AppSettingsCubit>().toggleLocale();
                        },
                        icon: const Icon(Icons.language),
                        tooltip: l10n.toggleLanguage,
                      ),
                      IconButton(
                        onPressed: () {
                          context.read<AppSettingsCubit>().toggleTheme();
                        },
                        icon: Icon(
                          isDark ? Icons.light_mode : Icons.dark_mode,
                          color: colorScheme.primary,
                        ),
                        tooltip: l10n.toggleTheme,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: MediaQuery.sizeOf(context).height / 20.0),
              Text(
                l10n.otpVerification,
                style: textTheme.headlineMedium,
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.otpSubtitle,
                style: textTheme.bodyLarge,
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (index) {
                  return SizedBox(
                    width: 56,
                    height: 56,
                    child: TextFormField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                      decoration: InputDecoration(
                        counterText: "",
                        contentPadding: EdgeInsets.zero,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: colorScheme.surface),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: colorScheme.primary,
                            width: 2,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 3) {
                          _focusNodes[index + 1].requestFocus();
                        } else if (value.isEmpty && index > 0) {
                          _focusNodes[index - 1].requestFocus();
                        }
                      },
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final otpCode =
                        _controllers.map((c) => c.text).join();
                    // Handle verify action with otpCode
                  }
                },
                child: Text(l10n.verify, style: textTheme.labelLarge),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(l10n.didNotReceiveCode, style: textTheme.bodyLarge),
                  TextButton(
                    onPressed: () {
                      // Handle resend code action
                    },
                    child: Text(
                      l10n.resendCode,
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
