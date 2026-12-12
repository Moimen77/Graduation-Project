import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// The drawing on "حسابك جاهز!": a pale blue disc, two thin mint rings, the
/// green check disc and the small accent dots from the design.
///
/// Same approach as [WelcomeIllustration]: widgets on a fixed 215 x 215 canvas,
/// scaled with [size] so it stays sharp on every screen. Colours are the theme
/// tokens plus the four accent values taken from the design.
class SuccessIllustration extends StatelessWidget {
  const SuccessIllustration({super.key, this.size = _canvas});

  /// Side of the square the drawing occupies.
  final double size;

  static const double _canvas = 215;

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
              // Pale disc with the two mint rings.
              Positioned.fill(
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    color: AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const Center(child: _Ring(diameter: 178)),
              const Center(child: _Ring(diameter: 146)),
              // Green check disc.
              Center(
                child: Container(
                  width: 111,
                  height: 111,
                  decoration: const BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 96,
                    color: Colors.white,
                  ),
                ),
              ),
              // Accent dots and dashes, positions read off the design.
              const Positioned(left: 40, top: 53, child: _Dot(12, _orange)),
              const Positioned(left: 167, top: 48, child: _Dot(10, _navy)),
              const Positioned(left: 29, top: 125, child: _Dot(10, _blue)),
              const Positioned(left: 173, top: 139, child: _Dot(11, _teal)),
              const Positioned(left: 40, top: 88, child: _Dash(_teal)),
              const Positioned(left: 170, top: 72, child: _Dash(_orange)),
              const Positioned(left: 154, top: 175, child: _Dash(_navy)),
            ],
          ),
        ),
      ),
    );
  }
}

// Accent colours from the design (they are not in AppColors).
const Color _orange = Color(0xFFF5A524);
const Color _navy = Color(0xFF2C3789);
const Color _blue = Color(0xFF1D6FA5);
const Color _teal = Color(0xFF0388A6);
const Color _mint = Color(0xFFA7DED0);

/// One of the two thin mint circles inside the pale disc.
class _Ring extends StatelessWidget {
  const _Ring({required this.diameter});

  final double diameter;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _mint, width: 2),
      ),
    );
  }
}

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

/// The short rounded dashes between the dots.
class _Dash extends StatelessWidget {
  const _Dash(this.color);

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 5,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.all(Radius.circular(2)),
      ),
    );
  }
}
