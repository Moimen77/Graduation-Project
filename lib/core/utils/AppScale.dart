import 'package:material_ui/material_ui.dart';

class AppScale {
  static double of(BuildContext c) =>
      (MediaQuery.sizeOf(c).width / 390).clamp(0.9, 1.25);
}
