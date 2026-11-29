import 'package:material_ui/material_ui.dart';

class NavBarItem extends StatelessWidget {
  final bool isSelected;
  final VoidCallback? onTap;
  final IconData icon;
  final IconData? unselectedIcon;
  final Color? selectedColor;
  final Color? unselectedColor;
  final double selectedIconSize;
  final double unselectedIconSize;
  final double dotRadius;
  final Duration duration;
  final Curve curve;

  const NavBarItem({
    super.key,
    this.isSelected = false,
    this.onTap,
    required this.icon,
    this.unselectedIcon,
    this.selectedColor,
    this.unselectedColor,
    this.selectedIconSize = 20.0,
    this.unselectedIconSize = 20.0,
    this.dotRadius = 2,
    this.duration = const Duration(milliseconds: 150),
    this.curve = Curves.easeInOut,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final disabledColor = Theme.of(context).disabledColor;

    final activeColor = selectedColor ?? colorScheme.primary;
    final inactiveColor = unselectedColor ?? disabledColor;

    final currentColor = isSelected ? activeColor : inactiveColor;
    final currentIconSize = isSelected ? selectedIconSize : unselectedIconSize;
    final currentIcon = isSelected ? icon : (unselectedIcon ?? icon);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      splashColor: colorScheme.error,
      highlightColor: colorScheme.error,
      overlayColor: WidgetStatePropertyAll(colorScheme.error),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<Color?>(
            duration: duration,
            curve: curve,
            tween: ColorTween(begin: currentColor, end: currentColor),
            builder: (context, animatedColor, child) {
              return AnimatedSwitcher(
                duration: duration,
                switchInCurve: curve,
                switchOutCurve: curve,
                child: Icon(
                  currentIcon,
                  key: ValueKey<IconData>(currentIcon),
                  color: animatedColor,
                  size: currentIconSize,
                ),
              );
            },
          ),
          ClipRect(
            child: AnimatedSize(
              duration: duration,
              curve: curve,
              alignment: Alignment.topCenter,
              child: isSelected
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 4),
                        AnimatedOpacity(
                          duration: duration,
                          curve: curve,
                          opacity: 1.0,
                          child: AnimatedSlide(
                            duration: duration,
                            curve: curve,
                            offset: Offset.zero,
                            child: Container(
                              width: dotRadius * 2,
                              height: dotRadius * 2,
                              decoration: BoxDecoration(
                                color: activeColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}

class NavBar extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? height;
  final double? width;
  final Color? color;
  final BorderRadiusGeometry? borderRadius;
  final Color? borderColor;
  final double borderWidth;
  final BorderStyle borderStyle;

  const NavBar({
    super.key,
    required this.children,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
    this.margin,
    this.height,
    this.width,
    this.color,
    this.borderRadius = const BorderRadius.all(Radius.circular(50.0)),
    this.borderColor = Colors.transparent,
    this.borderWidth = 0.0,
    this.borderStyle = BorderStyle.solid,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.surface;
    final effectiveBorderRadius = borderRadius ?? BorderRadius.circular(50.0);

    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveColor,
        borderRadius: effectiveBorderRadius,
        border: borderWidth > 0
            ? Border.all(
                color: borderColor ?? Colors.transparent,
                width: borderWidth,
                style: borderStyle,
              )
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: children,
      ),
    );
  }
}
