import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grauation_project/core/theme/app_colors.dart';
import 'package:grauation_project/core/theme/app_radii.dart';
import 'package:grauation_project/core/theme/app_sizes.dart';

class AppTheme {
  const AppTheme._();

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
  static TextTheme get _text => TextTheme(
    displayLarge: GoogleFonts.cairo(
fontSize: 40,
      fontWeight: FontWeight.w700,
      height: 1.25,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    displayMedium: GoogleFonts.cairo(
fontSize: 34,
      fontWeight: FontWeight.w700,
      height: 1.25,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    displaySmall: GoogleFonts.cairo(
fontSize: 30,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    headlineLarge: GoogleFonts.cairo(
fontSize: 30,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    headlineMedium: GoogleFonts.cairo(
fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    headlineSmall: GoogleFonts.cairo(
fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.35,
      letterSpacing: 0,
      color: AppColors.navy,
    ),
    titleLarge: GoogleFonts.cairo(
fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.35,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    titleMedium: GoogleFonts.cairo(
fontSize: 22,
      fontWeight: FontWeight.w600,
      height: 1.35,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    titleSmall: GoogleFonts.cairo(
fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 1.35,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    bodyLarge: GoogleFonts.cairo(
fontSize: 20,
      fontWeight: FontWeight.w400,
      height: 1.45,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    bodyMedium: GoogleFonts.cairo(
fontSize: 18,
      fontWeight: FontWeight.w400,
      height: 1.45,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    bodySmall: GoogleFonts.cairo(
fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.45,
      letterSpacing: 0,
      color: AppColors.muted,
    ),
    labelLarge: GoogleFonts.cairo(
fontSize: 22,
      fontWeight: FontWeight.w700,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    labelMedium: GoogleFonts.cairo(
fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.3,
      letterSpacing: 0,
      color: AppColors.ink,
    ),
    labelSmall: GoogleFonts.cairo(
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

      appBarTheme: AppBarThemeData(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.navy,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.navy, size: 26),
        titleTextStyle: GoogleFonts.cairo(
fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.navy,
          letterSpacing: 0,
        ),
      ),

      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: AppColors.surface,
        isDense: false,
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        constraints: BoxConstraints(minHeight: AppSizes.fieldHeight),
        hintStyle: GoogleFonts.cairo(
fontSize: 20,
          fontWeight: FontWeight.w400,
          color: AppColors.muted,
        ),
        labelStyle: GoogleFonts.cairo(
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
        errorStyle: GoogleFonts.cairo(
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
          textStyle: GoogleFonts.cairo(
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
          textStyle: GoogleFonts.cairo(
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
          textStyle: GoogleFonts.cairo(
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
          textStyle: GoogleFonts.cairo(
fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
      ),

      // Chips: pill shaped, 2 px border, pale fill. The theme carries the
      // unselected look; use AppChoiceChip for the teal selected border.
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.chipUnselected,
        selectedColor: AppColors.chipSelected,
        disabledColor: Color(0xFFF0F2F5),
        side: BorderSide(color: AppColors.chipBorderUnselected, width: 2),
        shape: StadiumBorder(),
        showCheckmark: false,
        elevation: 0,
        pressElevation: 0,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        labelStyle: GoogleFonts.cairo(
fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.navy,
        ),
        secondaryLabelStyle: GoogleFonts.cairo(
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
          return GoogleFonts.cairo(
fontSize: 16,
            height: 1.4,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.primary : AppColors.navUnselected,
          );
        }),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.navUnselected,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showUnselectedLabels: true,
        selectedLabelStyle: GoogleFonts.cairo(
fontSize: 16,
          height: 1.4,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: GoogleFonts.cairo(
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

      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.navy,
        contentTextStyle: GoogleFonts.cairo(
fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.card)),
        ),
      ),
    );
  }

}
