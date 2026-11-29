import 'package:material_ui/material_ui.dart';

class ControlsContainer extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;
  final Color? dividerColor;
  final double dividerThickness;

  const ControlsContainer({
    super.key,
    required this.children,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
    this.dividerColor,
    this.dividerThickness = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;
    final effectiveDividerColor = dividerColor ?? scaffoldBgColor;

    final List<Widget> childrenWithDividers = [];
    for (int i = 0; i < children.length; i++) {
      childrenWithDividers.add(children[i]);
      if (i < children.length - 1) {
        childrenWithDividers.add(
          Divider(
            height: 1,
            thickness: dividerThickness,
            color: effectiveDividerColor,
          ),
        );
      }
    }

    return Container(
      width: double.infinity,
      padding: padding,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: ClipRect(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: childrenWithDividers,
        ),
      ),
    );
  }
}
