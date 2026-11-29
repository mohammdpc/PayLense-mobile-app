import 'package:material_ui/material_ui.dart';
import 'package:paylens/l10n/app_localizations.dart';

class PasswordTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final VoidCallback? onEditingComplete;

  const PasswordTextField({
    super.key,
    this.controller,
    this.hintText,
    this.validator,
    this.onChanged,
    this.onEditingComplete,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    return TextFormField(
      controller: widget.controller,
      obscureText: _isObscured,
      style: textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: widget.hintText ?? l10n?.enterPassword ?? 'Enter your password',
        suffixIcon: TextButton(
          onPressed: () {
            setState(() {
              _isObscured = !_isObscured;
            });
          },
          style: const ButtonStyle(
            visualDensity: VisualDensity.compact,
          ),
          child: Text(
            _isObscured
                ? (l10n?.show ?? 'Show')
                : (l10n?.hide ?? 'Hide'),
            style: textTheme.labelMedium,
          ),
        ),
      ),
      onChanged: widget.onChanged,
      onEditingComplete: widget.onEditingComplete ?? () => primaryFocus?.nextFocus(),
      validator: widget.validator,
    );
  }
}
