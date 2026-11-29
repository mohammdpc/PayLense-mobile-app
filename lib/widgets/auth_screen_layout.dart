import 'package:material_ui/material_ui.dart';

class AuthScreenLayout extends StatelessWidget {
  final GlobalKey<FormState>? formKey;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool resizeToAvoidBottomInset;

  const AuthScreenLayout({
    super.key,
    this.formKey,
    required this.child,
    this.padding,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: padding ?? const EdgeInsets.all(24.0),
            child: Form(
              key: formKey,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
