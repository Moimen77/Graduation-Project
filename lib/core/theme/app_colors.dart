import 'package:material_ui/material_ui.dart';

class AppColors {
  const AppColors._();

  // Brand ---------------------------------------------------------------
  /// Primary buttons, selected nav item, focused field border, icon strokes.
  /// Sampled from the "متابعة" button and the bell icon on the home screen.
  static const Color primary = Color(0xFF004884);

  /// Secondary teal: progress bar, selected chip border, illustration accents.
  static const Color secondary = Color(0xFF0388A6);

  /// Darker teal used for the progress bar fill and text links.
  static const Color secondaryDark = Color(0xFF026F89);

  /// Success green, from the check mark on "حسابك جاهز!".
  static const Color success = Color(0xFF00A685);

  // Surfaces -------------------------------------------------------------
  /// Screen background behind every frame.
  static const Color background = Color(0xFFF7FAFC);
  static const Color surface = Color(0xFFFFFFFF);

  /// Icon circles on the home cards (40 px tinted circle behind each icon).
  static const Color primaryContainer = Color(0xFFD4ECFF);

  /// Selected chip fill ("ب الكلام").
  static const Color chipSelected = Color(0xFFDDF8FD);

  /// Unselected chip fill ("ب اللمس").
  static const Color chipUnselected = Color(0xFFEEF7FF);

  /// Unselected chip border.
  static const Color chipBorderUnselected = Color(0xFF457ABF);

  // Text -----------------------------------------------------------------
  /// Body and labels.
  static const Color ink = Color(0xFF243333);

  /// Headings, greeting, chip labels, app bar titles.
  static const Color navy = Color(0xFF0F385A);

  /// Placeholders and secondary text.
  static const Color muted = Color(0xFF5B5D5F);

  /// Unselected bottom navigation labels and icons.
  static const Color navUnselected = Color(0xFF8E9698);

  // Lines ----------------------------------------------------------------
  /// 1 px border on input fields and cards.
  static const Color outline = Color(0xFF6F7B8E);

  /// Lighter divider / disabled border.
  static const Color outlineVariant = Color(0xFFC1CBD9);

  /// Not in the design, Material's default red is used.
  static const Color error = Color(0xFFB3261E);
}
