import 'package:material_ui/material_ui.dart';

class NotificationBar extends SnackBar {
  NotificationBar({
    super.key,
    required String message,
    required BuildContext context,
    Color? color,
    IconData? icon,
  }) : super(
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          content: Card(
            color: (color ?? Theme.of(context).colorScheme.errorContainer),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: color ?? Theme.of(context).colorScheme.error,
                width: 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Row(
                children: [
                  Icon(
                    icon ??
                        (color == null
                            ? Icons.error_outline
                            : Icons.check_circle_outline),
                    color: color ?? Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      message,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );

  static void show(
    BuildContext context, {
    required String message,
    Color? color,
    IconData? icon,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      NotificationBar(
        context: context,
        message: message,
        color: color,
        icon: icon,
      ),
    );
  }
}
