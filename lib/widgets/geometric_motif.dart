import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Understated 8-point Islamic geometric rosette (Rub el Hizb inspired).
class GeometricMotif extends StatelessWidget {
  final double size;
  final Color color;
  final double strokeWidth;

  const GeometricMotif({
    super.key,
    this.size = 120,
    required this.color,
    this.strokeWidth = 1.2,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _GeometricMotifPainter(
        color: color,
        strokeWidth: strokeWidth,
      ),
    );
  }
}

class _GeometricMotifPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  _GeometricMotifPainter({
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    // Two overlapping squares forming an 8-point star.
    for (final angle in [0.0, math.pi / 4]) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      final side = radius * 1.4142;
      canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: side, height: side),
        paint,
      );
      canvas.restore();
    }

    // Subtle enclosing circle & inner ring.
    canvas.drawCircle(center, radius, paint..strokeWidth = strokeWidth * 0.7);
    canvas.drawCircle(
      center,
      radius * 0.56,
      paint..strokeWidth = strokeWidth * 0.6,
    );
    canvas.drawCircle(center, radius * 0.14, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _GeometricMotifPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
  }
}

/// Tactile circular progress ring used in the Tasbeeh screen.
class TasbeehRingPainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color activeColor;
  final double strokeWidth;

  TasbeehRingPainter({
    required this.progress,
    required this.trackColor,
    required this.activeColor,
    this.strokeWidth = 6.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final sweep = 2 * math.pi * progress.clamp(0.0, 1.0);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweep,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant TasbeehRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.activeColor != activeColor;
  }
}
