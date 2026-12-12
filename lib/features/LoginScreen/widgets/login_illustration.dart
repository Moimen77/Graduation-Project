import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// The drawing under the sign-in button: an open door with a key, a plant and a
/// heart in a speech bubble.
///
/// There is no PNG for it in assets/ and no shared widget that draws it, so it
/// is painted on a fixed 250 x 190 canvas and scaled with [width], the same way
/// [WelcomeIllustration] keeps its drawing sharp at any size. The door frame
/// uses [AppColors.primary]; the rest are the colours sampled from the design.
class LoginIllustration extends StatelessWidget {
  const LoginIllustration({super.key, this.width = 262});

  final double width;

  static const double _canvasWidth = 250;
  static const double _canvasHeight = 190;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: width,
        height: width * (_canvasHeight / _canvasWidth),
        child: CustomPaint(
          painter: _LoginIllustrationPainter(),
          isComplex: true,
        ),
      ),
    );
  }
}

// Sampled from the design; AppColors has no token for these.
const Color _doorLeaf = Color(0xFF056D86);
const Color _doorLeafSeam = Color(0xFF04566B);
const Color _doorway = Color(0xFFDCF8FC);
const Color _pale = Color(0xFFEAF9FB);
const Color _bubble = Color(0xFFD5F8FA);
const Color _accent = Color(0xFFF2A73B);
const Color _leaf = Color(0xFF007858);
const Color _arc = Color(0xFFBFE9F0);

class _LoginIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 250, size.height / 190);
    final Paint fill = Paint()..isAntiAlias = true;

    // Pale disc behind the plant.
    canvas.drawCircle(const Offset(206, 150), 34, fill..color = _pale);

    // Speech bubble with the heart.
    final RRect bubble = RRect.fromRectAndRadius(
      const Rect.fromLTWH(186, 2, 62, 62),
      const Radius.circular(16),
    );
    canvas.drawRRect(bubble, fill..color = _bubble);
    final Path tail = Path()
      ..moveTo(198, 62)
      ..lineTo(212, 62)
      ..lineTo(203, 75)
      ..close();
    canvas.drawPath(tail, fill..color = _bubble);
    canvas.drawPath(_heart(const Offset(217, 32), 30, 27), fill..color = _leaf);

    // The two arcs at the left of the door.
    final Paint stroke = Paint()
      ..isAntiAlias = true
      ..color = _arc
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(38, 66), radius: 12),
      math.pi * 0.72,
      math.pi * 0.56,
      false,
      stroke,
    );
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(38, 66), radius: 22),
      math.pi * 0.74,
      math.pi * 0.52,
      false,
      stroke,
    );

    // Door frame, doorway and the warm inner edge.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(41, 8, 146, 168),
        const Radius.circular(9),
      ),
      fill..color = AppColors.primary,
    );
    canvas.drawRect(
      const Rect.fromLTWH(100, 20, 62, 128),
      fill..color = _doorway,
    );
    canvas.drawRect(
      const Rect.fromLTWH(162, 20, 8, 136),
      fill..color = _accent,
    );
    canvas.drawRect(
      const Rect.fromLTWH(100, 148, 70, 8),
      fill..color = _accent,
    );

    // The open leaf, in front of the frame.
    final Path leaf = Path()
      ..moveTo(41, 22)
      ..lineTo(100, 10)
      ..lineTo(100, 176)
      ..lineTo(41, 176)
      ..close();
    canvas.drawPath(leaf, fill..color = _doorLeaf);
    canvas.drawRect(
      const Rect.fromLTWH(54, 18, 2.5, 158),
      fill..color = _doorLeafSeam,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(60, 92, 9, 28),
        const Radius.circular(4),
      ),
      fill..color = _doorway,
    );
    canvas.drawCircle(const Offset(64.5, 110), 4, fill..color = _accent);

    // Key card.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 130, 106, 58),
        const Radius.circular(18),
      ),
      fill..color = _pale,
    );

    // Key.
    canvas.drawCircle(const Offset(24, 159), 12, fill..color = _accent);
    canvas.drawCircle(const Offset(24, 159), 5.5, fill..color = _pale);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(35, 154, 50, 10),
        const Radius.circular(4),
      ),
      fill..color = AppColors.navy,
    );
    for (final double x in <double>[61, 73]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, 162, 7, 10),
          const Radius.circular(2),
        ),
        fill..color = AppColors.navy,
      );
    }

    // Plant.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(181, 148, 52, 10),
        const Radius.circular(4),
      ),
      fill..color = _doorLeaf,
    );
    final Path pot = Path()
      ..moveTo(186, 156)
      ..lineTo(228, 156)
      ..lineTo(221, 186)
      ..lineTo(193, 186)
      ..close();
    canvas.drawPath(pot, fill..color = _doorLeaf);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(203, 118, 4, 34),
        const Radius.circular(2),
      ),
      fill..color = _leaf,
    );
    _drawLeaf(canvas, const Offset(191, 112), 15, 8, -0.6, fill);
    _drawLeaf(canvas, const Offset(217, 104), 15, 8, -0.5, fill);
  }

  void _drawLeaf(
    Canvas canvas,
    Offset center,
    double rx,
    double ry,
    double angle,
    Paint fill,
  ) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2),
      fill..color = _leaf,
    );
    canvas.restore();
  }

  Path _heart(Offset center, double width, double height) {
    final double x = center.dx;
    final double y = center.dy;
    return Path()
      ..moveTo(x, y + height / 2)
      ..cubicTo(
        x - width,
        y + height / 6,
        x - width / 2,
        y - height / 2,
        x,
        y - height / 6,
      )
      ..cubicTo(
        x + width / 2,
        y - height / 2,
        x + width,
        y + height / 6,
        x,
        y + height / 2,
      )
      ..close();
  }

  @override
  bool shouldRepaint(covariant _LoginIllustrationPainter oldDelegate) => false;
}
