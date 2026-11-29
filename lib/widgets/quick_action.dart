import 'package:material_ui/material_ui.dart';

class QuickAction extends StatelessWidget {
  final String title;
  final Color? backgroundColor;
  final IconData? icon;
  final Color? iconColor;
  final Widget? widget;
  final double? size;
  final VoidCallback? onTap;

  const QuickAction({
    super.key,
    required this.title,
    this.backgroundColor,
    this.icon,
    this.iconColor,
    this.widget,
    this.size,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final disabledColor = Theme.of(context).disabledColor;
    final effectiveSize = size ?? 48.0;

    Widget avatarChild;
    if (icon != null) {
      avatarChild = Icon(
        icon,
        size: effectiveSize * 0.5,
        color: iconColor ?? Theme.of(context).colorScheme.onSurface,
      );
    } else if (widget != null) {
      avatarChild = widget!;
    } else {
      avatarChild = const SizedBox.shrink();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: effectiveSize / 2,
          backgroundColor:
              backgroundColor ?? Theme.of(context).colorScheme.surface,
          child: InkWell(
            onTap: onTap,
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            child: avatarChild,
          ),
        ),

        const SizedBox(height: 6),
        Text(
          title,
          style: textTheme.bodySmall?.copyWith(
            fontSize: 10,
            fontWeight: FontWeight.normal,
            color: disabledColor,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
