import 'package:material_ui/material_ui.dart';

double getHeight(BuildContext context, double h) {
  return (h * MediaQuery.sizeOf(context).height) / 844;
}

double getWidth(BuildContext context, double w) {
  return (w * MediaQuery.sizeOf(context).width) / 390;
}
