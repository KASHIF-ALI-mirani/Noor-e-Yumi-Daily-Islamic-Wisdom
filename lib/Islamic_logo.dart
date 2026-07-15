import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// The circular star-badge logo used across the content screens.
/// A simplified CustomPainter recreation of the original SVG mark.
class IslamicLogo extends StatelessWidget {
  const IslamicLogo({super.key, this.size = 52});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _IslamicLogoPainter()),
    );
  }
}

class _IslamicLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Base circle.
    canvas.drawCircle(
      center,
      radius - 1.5,
      Paint()..color = IslamicColors.deepGreen,
    );

    // Gold ring.
    canvas.drawCircle(
      center,
      radius - 1.5,
      Paint()
        ..color = IslamicColors.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Eight-point star outline.
    final starPath = Path();
    const points = 8;
    for (int i = 0; i < points; i++) {
      final angle = (i * 2 * math.pi) / points - math.pi / 2;
      final r = i.isEven ? radius * 0.62 : radius * 0.32;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      if (i == 0) {
        starPath.moveTo(x, y);
      } else {
        starPath.lineTo(x, y);
      }
    }
    starPath.close();
    canvas.drawPath(
      starPath,
      Paint()
        ..color = IslamicColors.gold.withAlpha((0.55 * 255).round())
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // Inner ring accent.
    canvas.drawCircle(
      center,
      radius * 0.32,
      Paint()
        ..color = IslamicColors.gold.withAlpha((0.4 * 255).round())
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
