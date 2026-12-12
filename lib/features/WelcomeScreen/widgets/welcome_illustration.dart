import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radii.dart';

/// The hero drawing on the welcome screen: a profile card on a pale blue disc,
/// with the small accent dots from the design.
///
/// Drawn with widgets on a fixed 204 x 204 canvas and scaled with [size], so it
/// stays sharp on every screen. Colours are the existing theme tokens; the three
/// accent dots are the only values taken from the design alone.
class WelcomeIllustration extends StatelessWidget {
  const WelcomeIllustration({super.key, this.size = _canvas});

  /// Side of the square the drawing occupies.
  final double size;

  static const double _canvas = 204;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: _canvas,
          height: _canvas,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const Positioned(left: 24, top: 49, child: _Dot(13, _orange)),
              const Positioned(left: 190, top: 37, child: _Dot(12, _navy)),
              const Positioned(left: 22, top: 169, child: _Dot(11, _violet)),
              const Positioned(left: 34, top: 30, child: _Card()),
              const Positioned(
                left: 163,
                top: 150,
                child: Icon(
                  Icons.verified_user,
                  size: 34,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Accent dots, taken from the design (they are not in AppColors).
const Color _orange = Color(0xFFF5A524);
const Color _navy = Color(0xFF2C3789);
const Color _violet = Color(0xFF6972AC);

class _Dot extends StatelessWidget {
  const _Dot(this.diameter, this.color);

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

/// White card with the avatar, two placeholder lines and the filled bar.
class _Card extends StatelessWidget {
  const _Card();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 136,
      height: 152,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 9),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadii.card)),
        border: Border.all(color: AppColors.outline, width: 1.5),
      ),
      child: Column(
        children: [
          const _Avatar(),
          const SizedBox(height: 12),
          const _Line(width: 92, height: 12),
          const SizedBox(height: 8),
          const _Line(width: 92, height: 12),
          const SizedBox(height: 9),
          Container(
            width: 76,
            height: 11,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.all(Radius.circular(height / 2)),
      ),
    );
  }
}

/// Round avatar placeholder with the small "add" badge on its corner.
class _Avatar extends StatelessWidget {
  const _Avatar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58,
      height: 56,
      child: Stack(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.chipBorderUnselected,
                width: 1.5,
              ),
            ),
            child: const Icon(
              Icons.person,
              size: 38,
              color: AppColors.chipBorderUnselected,
            ),
          ),
          Positioned(
            left: 36,
            top: 34,
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, size: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
