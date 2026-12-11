// ============================================================================
// AppTheme · Graduation Project (Flutter, Material 3, Arabic / RTL)
//
// Source of truth: the Figma file "Graduation Project"
//   https://www.figma.com/design/yo3RAAb8SH4AewPZs7JX4i/Graduation-Project
//
// Written against Flutter 3.35+ (the *ThemeData component types). On an older
// SDK swap InputDecorationThemeData -> InputDecorationTheme and
// AppBarThemeData -> AppBarTheme.
// ============================================================================

import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_radii.dart';
import 'app_sizes.dart';

class AppTheme {
  const AppTheme._();

  static const String fontFamily = 'Cairo';

  // Base color scheme -----------------------------------------------------
  static const ColorScheme _scheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: Colors.white,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.navy,
    secondary: AppColors.secondary,
    onSecondary: Colors.white,
    secondaryContainer: AppColors.chipSelected,
    onSecondaryContainer: AppColors.navy,
    tertiary: AppColors.success,
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFD3F4EA), // derived tint, not in the design
    onTertiaryContainer: Color(0xFF04372E),
    error: AppColors.error,
    onError: Colors.white,
    errorContainer: Color(0xFFF9DEDC),
    onErrorContainer: Color(0xFF410E0B),
    surface: AppColors.surface,
    onSurface: AppColors.ink,
    surfaceDim: Color(0xFFDCE7F0), // derived
    surfaceBright: AppColors.surface,
    surfaceContainerLowest: AppColors.surface,
    surfaceContainerLow: AppColors.chipUnselected,
    surfaceContainer: Color(0xFFE8F1FA), // derived
    surfaceContainerHigh: AppColors.primaryContainer,
    surfaceContainerHighest: Color(0xFFC9E4F7), // derived
    onSurfaceVariant: AppColors.muted,
    outline: AppColors.outline,
    outlineVariant: AppColors.outlineVariant,
    shadow: Color(0x1A0F385A),
    scrim: Color(0x66000000),
    inverseSurface: AppColors.navy,
    onInverseSurface: AppColors.background,
    inversePrimary: Color(0xFF9FC9F3), // derived
    surfaceTint: Colors.transparent, // keep cards white under M3 elevation
  );

  // Type ------------------------------------------------------------------
  /// Measured glyph heights on the Figma screens drove these sizes:
  /// welcome hero ~40, screen titles ~28, card and field labels ~24,
  /// greeting and chips ~22, field text ~20, helper text ~16.
  static const TextTheme _text = TextTheme(
    displayLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 40,
      fontWeight: FontWeight.w700,
      height: 1.25,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    displayMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 34,
      fontWeight: FontWeight.w700,
      height: 1.25,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    displaySmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 30,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    headlineLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 30,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    headlineMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    headlineSmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.35,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    titleLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.35,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    titleMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 22,
      fontWeight: FontWeight.w600,
      height: 1.35,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    titleSmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 1.35,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    bodyLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 20,
      fontWeight: FontWeight.w400,
      height: 1.45,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    bodyMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w400,
      height: 1.45,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    bodySmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.45,
      letterSpacing: 0,
      color: AppColors.muted,
    ),
    labelLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 22,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    labelMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    labelSmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.muted,
    ),
  );

  // Shared shapes ---------------------------------------------------------
  static const RoundedRectangleBorder buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(AppRadii.button)),
  );

  static const RoundedRectangleBorder cardShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(AppRadii.card)),
    side: BorderSide(color: AppColors.outline, width: 1),
  );

  static const OutlineInputBorder _fieldBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(AppRadii.field)),
    borderSide: BorderSide(color: AppColors.outline, width: 1),
  );

  /// Flat white card with the thin slate border used across the app.
  static BoxDecoration get cardDecoration => BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadii.card)),
        border: Border.all(color: AppColors.outline, width: 1),
      );

  // Theme -----------------------------------------------------------------
  static ThemeData get light {
    final ThemeData base = ThemeData(
      useMaterial3: true,
      colorScheme: _scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      // Passed to the constructor (not copyWith) so Flutter merges them with
      // its default typography, which keeps the Arabic script metrics.
      textTheme: _text,
      primaryTextTheme: _text.apply(
        bodyColor: AppColors.navy,
        displayColor: AppColors.navy,
      ),
    );

    return base.copyWith(
      iconTheme: const IconThemeData(color: AppColors.navy, size: 26),
      dividerTheme: const DividerThemeData(
        color: AppColors.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      // App bar: the design has no coloured bar, the title sits on the
      // #F7FAFC background (welcome screen "أهلًا بك").
      appBarTheme: const AppBarThemeData(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.navy, size: 26),
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.navy,
          letterSpacing: 0,
        ),
      ),

      // Text fields: white fill, 1 px slate border, 12 radius, 56 tall.
      // The design puts its labels above the field ("الاسم", "البريد
      // الإلكتروني"), so floating labels are turned off.
      inputDecorationTheme: const InputDecorationThemeData(
        filled: true,
        fillColor: AppColors.surface,
        isDense: false,
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        constraints: BoxConstraints(minHeight: AppSizes.fieldHeight),
        hintStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: AppColors.muted,
        ),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        prefixIconColor: AppColors.outline,
        suffixIconColor: AppColors.outline,
        border: _fieldBorder,
        enabledBorder: _fieldBorder,
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.field)),
          borderSide: BorderSide(color: AppColors.outlineVariant, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.field)),
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.field)),
          borderSide: BorderSide(color: AppColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.field)),
          borderSide: BorderSide(color: AppColors.error, width: 2),
        ),
        errorStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.error,
        ),
      ),

      // Primary button: solid #004884, white bold label, 12 radius, 64 tall.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.outlineVariant,
          disabledForegroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: buttonShape,
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.outlineVariant,
          disabledForegroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: buttonShape,
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
          ),
        ),
      ),

      // Secondary action: outlined #004884 ("تسجيل الدخول" on the welcome
      // screen).
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: buttonShape,
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
          ),
        ),
      ),

      // Inline links ("تسجيل دخول" under the sign-up button).
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.secondaryDark,
          minimumSize: const Size(48, 44),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
      ),

      // Chips: pill shaped, 2 px border, pale fill. The theme carries the
      // unselected look; use AppChoiceChip for the teal selected border.
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.chipUnselected,
        selectedColor: AppColors.chipSelected,
        disabledColor: Color(0xFFF0F2F5),
        side: BorderSide(color: AppColors.chipBorderUnselected, width: 2),
        shape: StadiumBorder(),
        showCheckmark: false,
        elevation: 0,
        pressElevation: 0,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.navy,
        ),
        secondaryLabelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.navy,
        ),
      ),

      // Bottom navigation: plain white bar, blue when selected, no M3 pill.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: AppSizes.navBarHeight,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final bool selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 26,
            color: selected ? AppColors.primary : AppColors.navUnselected,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final bool selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: fontFamily,
            fontSize: 16,
            height: 1.4,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.primary : AppColors.navUnselected,
          );
        }),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.navUnselected,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 16,
          height: 1.4,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 16,
          height: 1.4,
          fontWeight: FontWeight.w500,
        ),
      ),

      // Sign-up progress bar (two teal segments on a pale track).
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.secondaryDark,
        linearTrackColor: AppColors.primaryContainer,
        linearMinHeight: 8,
      ),

      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.navy,
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.card)),
        ),
      ),
    );
  }
}
