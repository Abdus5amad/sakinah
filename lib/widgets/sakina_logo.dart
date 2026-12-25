import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Minimal geometric brand emblem for Sakina: a quiet sanctuary arch
/// enclosing a gentle stillness horizon and subtle antique-gold point.
class SakinaLogoMark extends StatelessWidget {
  final double size;
  final Color primaryColor;
  final Color accentColor;

  const SakinaLogoMark({
    super.key,
    this.size = 72,
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _SakinaLogoPainter(
        primaryColor: primaryColor,
        accentColor: accentColor,
      ),
    );
  }
}

class _SakinaLogoPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  _SakinaLogoPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final outerStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.06
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final innerStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.036
      ..strokeCap = StrokeCap.round;

    // Outer serene arch
    final outerPath = Path()
      ..moveTo(s * 0.24, s * 0.72)
      ..lineTo(s * 0.24, s * 0.48)
      ..arcTo(
        Rect.fromCircle(center: Offset(s * 0.5, s * 0.48), radius: s * 0.26),
        math.pi,
        math.pi,
        false,
      )
      ..lineTo(s * 0.76, s * 0.72);
    canvas.drawPath(outerPath, outerStroke);

    // Horizon base line
    canvas.drawLine(
      Offset(s * 0.16, s * 0.72),
      Offset(s * 0.84, s * 0.72),
      outerStroke..strokeWidth = s * 0.048,
    );

    // Inner quiet arc
    canvas.drawArc(
      Rect.fromCircle(center: Offset(s * 0.5, s * 0.62), radius: s * 0.14),
      math.pi,
      math.pi,
      false,
      innerStroke,
    );

    // Stillness gold dot
    canvas.drawCircle(
      Offset(s * 0.5, s * 0.34),
      s * 0.055,
      Paint()..color = accentColor,
    );
  }

  @override
  bool shouldRepaint(covariant _SakinaLogoPainter oldDelegate) {
    return oldDelegate.primaryColor != primaryColor ||
        oldDelegate.accentColor != accentColor;
  }
}
