import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/salah.dart';
import '../theme/sakinah_theme.dart';

/// Clean, lightweight animated 2D silhouette illustration for every Salah,
/// Wudu, and Ghusl posture — zero heavy image assets, razor-sharp on any screen.
class SalahIllustration extends StatefulWidget {
  final SalahPose pose;
  final double height;
  final bool showControls;

  const SalahIllustration({
    super.key,
    required this.pose,
    this.height = 190,
    this.showControls = true,
  });

  @override
  State<SalahIllustration> createState() => _SalahIllustrationState();
}

class _SalahIllustrationState extends State<SalahIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _playing = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _playing = !_playing;
      if (_playing) {
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Container(
      height: widget.height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: p.primarySoft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.border),
      ),
      child: Stack(
        children: [
          Center(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = Curves.easeInOut.transform(_controller.value);
                  return CustomPaint(
                    size: Size(widget.height * 0.95, widget.height * 0.85),
                    painter: _SalahPosePainter(
                      pose: widget.pose,
                      t: t,
                      primary: p.primary,
                      gold: p.gold,
                      matColor: p.primary.withValues(alpha: 0.16),
                    ),
                  );
                },
              ),
            ),
          ),
          if (widget.showControls)
            Positioned(
              right: 10,
              bottom: 10,
              child: Material(
                color: p.surface.withValues(alpha: 0.9),
                shape: CircleBorder(side: BorderSide(color: p.border)),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: _togglePlay,
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: Icon(
                      _playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      size: 16,
                      color: p.primary,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SalahPosePainter extends CustomPainter {
  final SalahPose pose;
  final double t;
  final Color primary;
  final Color gold;
  final Color matColor;

  _SalahPosePainter({
    required this.pose,
    required this.t,
    required this.primary,
    required this.gold,
    required this.matColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final floorY = h * 0.84;

    // Prayer mat subtle base line
    final matPaint = Paint()
      ..color = matColor
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, floorY - 3, w * 0.84, 7),
        const Radius.circular(4),
      ),
      matPaint,
    );

    final bodyPaint = Paint()
      ..color = primary
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final limbPaint = Paint()
      ..color = primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final accentPaint = Paint()
      ..color = gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final cx = w * 0.5;

    switch (pose) {
      case SalahPose.preparation:
      case SalahPose.qiyam:
        final breath = t * 2.5;
        _drawStanding(canvas, cx, floorY - breath, bodyPaint, limbPaint,
            handsRaised: false, folded: false);
        // Subtle Qiblah arrow
        canvas.drawLine(
          Offset(w * 0.72, h * 0.24),
          Offset(w * 0.85, h * 0.24),
          accentPaint,
        );
        canvas.drawLine(
          Offset(w * 0.81, h * 0.20),
          Offset(w * 0.85, h * 0.24),
          accentPaint,
        );
        canvas.drawLine(
          Offset(w * 0.81, h * 0.28),
          Offset(w * 0.85, h * 0.24),
          accentPaint,
        );
        break;

      case SalahPose.takbeer:
        _drawStanding(canvas, cx, floorY, bodyPaint, limbPaint,
            handsRaised: true, folded: false, raiseProgress: t);
        break;

      case SalahPose.handsFolded:
        final breath = t * 2.0;
        _drawStanding(canvas, cx, floorY - breath, bodyPaint, limbPaint,
            handsRaised: false, folded: true);
        break;

      case SalahPose.qawmah:
        // Animated rising smoothly from slight bow to upright
        final bend = (1.0 - t) * 0.25;
        _drawBow(canvas, cx, floorY, bend, bodyPaint, limbPaint);
        break;

      case SalahPose.ruku:
        // Smooth gentle bow settle
        final bend = 0.82 + t * 0.18;
        _drawBow(canvas, cx, floorY, bend, bodyPaint, limbPaint);
        break;

      case SalahPose.sujood:
        final settle = t * 3.0;
        _drawSujood(canvas, cx, floorY, settle, bodyPaint, limbPaint);
        break;

      case SalahPose.jalsah:
      case SalahPose.tashahhud:
        final fingerLift = pose == SalahPose.tashahhud ? t * 8.0 : 0.0;
        _drawSitting(canvas, cx, floorY, fingerLift, bodyPaint, limbPaint,
            accentPaint,
            showFinger: pose == SalahPose.tashahhud);
        break;

      case SalahPose.salam:
        // Head turns smoothly left/right representing right then left Salam
        final turnOffset = math.sin(t * math.pi * 2) * 5.0;
        _drawSitting(canvas, cx, floorY, 0, bodyPaint, limbPaint, accentPaint,
            showFinger: false, headShift: turnOffset);
        // Subtle turning arc above head
        canvas.drawArc(
          Rect.fromCenter(
              center: Offset(cx, floorY - 78), width: 46, height: 14),
          math.pi * 1.1,
          math.pi * 0.8,
          false,
          accentPaint,
        );
        break;

      case SalahPose.wuduWash:
        _drawWaterMotif(canvas, cx, floorY, t, primary, gold, false);
        break;

      case SalahPose.ghuslBath:
        _drawWaterMotif(canvas, cx, floorY, t, primary, gold, true);
        break;
    }
  }

  void _drawStanding(
    Canvas canvas,
    double cx,
    double floorY,
    Paint bodyPaint,
    Paint limbPaint, {
    required bool handsRaised,
    required bool folded,
    double raiseProgress = 1.0,
  }) {
    // Head
    canvas.drawCircle(Offset(cx, floorY - 104), 11, bodyPaint);
    // Torso
    final torso = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx, floorY - 68),
        width: 24,
        height: 46,
      ),
      const Radius.circular(10),
    );
    canvas.drawRRect(torso, bodyPaint);
    // Legs
    canvas.drawLine(
        Offset(cx - 6, floorY - 46), Offset(cx - 7, floorY - 4), limbPaint);
    canvas.drawLine(
        Offset(cx + 6, floorY - 46), Offset(cx + 7, floorY - 4), limbPaint);

    // Arms
    if (handsRaised) {
      final handY = floorY - 72 - (raiseProgress * 32);
      canvas.drawLine(
        Offset(cx - 12, floorY - 82),
        Offset(cx - 24, handY),
        limbPaint..strokeWidth = 6,
      );
      canvas.drawLine(
        Offset(cx + 12, floorY - 82),
        Offset(cx + 24, handY),
        limbPaint..strokeWidth = 6,
      );
    } else if (folded) {
      canvas.drawLine(
        Offset(cx - 12, floorY - 82),
        Offset(cx + 2, floorY - 64),
        limbPaint..strokeWidth = 6,
      );
      canvas.drawLine(
        Offset(cx + 12, floorY - 82),
        Offset(cx - 2, floorY - 66),
        limbPaint..strokeWidth = 6,
      );
    } else {
      canvas.drawLine(
        Offset(cx - 13, floorY - 82),
        Offset(cx - 16, floorY - 44),
        limbPaint..strokeWidth = 6,
      );
      canvas.drawLine(
        Offset(cx + 13, floorY - 82),
        Offset(cx + 16, floorY - 44),
        limbPaint..strokeWidth = 6,
      );
    }
    limbPaint.strokeWidth = 7.5;
  }

  void _drawBow(
    Canvas canvas,
    double cx,
    double floorY,
    double bend,
    Paint bodyPaint,
    Paint limbPaint,
  ) {
    final hip = Offset(cx - 18, floorY - 48);
    final shoulder = Offset(
      hip.dx + bend * 46,
      hip.dy - (1.0 - bend) * 42,
    );
    final head = Offset(shoulder.dx + bend * 18, shoulder.dy - (1.0 - bend) * 16);

    // Legs
    canvas.drawLine(hip, Offset(hip.dx, floorY - 4), limbPaint);
    // Back / Torso
    canvas.drawLine(hip, shoulder, limbPaint..strokeWidth = 14);
    // Head
    canvas.drawCircle(head, 10.5, bodyPaint);
    // Arms to knees
    canvas.drawLine(
      shoulder,
      Offset(hip.dx + 8 + bend * 12, floorY - 34),
      limbPaint..strokeWidth = 5.5,
    );
    limbPaint.strokeWidth = 7.5;
  }

  void _drawSujood(
    Canvas canvas,
    double cx,
    double floorY,
    double settle,
    Paint bodyPaint,
    Paint limbPaint,
  ) {
    final knee = Offset(cx - 22, floorY - 4);
    final hip = Offset(cx - 14, floorY - 38 - settle * 0.4);
    final shoulder = Offset(cx + 18, floorY - 14 + settle * 0.4);
    final head = Offset(cx + 34, floorY - 10);

    // Shins & feet
    canvas.drawLine(Offset(cx - 42, floorY - 4), knee, limbPaint);
    // Thighs
    canvas.drawLine(knee, hip, limbPaint);
    // Curved back
    final backPath = Path()
      ..moveTo(hip.dx, hip.dy)
      ..quadraticBezierTo(cx + 2, floorY - 34, shoulder.dx, shoulder.dy);
    canvas.drawPath(backPath, limbPaint..strokeWidth = 12);
    // Head touching floor
    canvas.drawCircle(head, 9.5, bodyPaint);
    // Arm & palm on floor
    canvas.drawLine(shoulder, Offset(cx + 28, floorY - 4),
        limbPaint..strokeWidth = 5.5);
    limbPaint.strokeWidth = 7.5;
  }

  void _drawSitting(
    Canvas canvas,
    double cx,
    double floorY,
    double fingerLift,
    Paint bodyPaint,
    Paint limbPaint,
    Paint accentPaint, {
    required bool showFinger,
    double headShift = 0,
  }) {
    // Folded legs base
    canvas.drawLine(
      Offset(cx - 28, floorY - 5),
      Offset(cx + 28, floorY - 5),
      limbPaint..strokeWidth = 9,
    );
    // Torso
    final torso = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx - 4, floorY - 34),
        width: 24,
        height: 44,
      ),
      const Radius.circular(10),
    );
    canvas.drawRRect(torso, bodyPaint);
    // Head
    canvas.drawCircle(Offset(cx - 4 + headShift, floorY - 68), 11, bodyPaint);
    // Forearm resting on knee
    canvas.drawLine(
      Offset(cx + 4, floorY - 42),
      Offset(cx + 24, floorY - 18),
      limbPaint..strokeWidth = 6,
    );
    if (showFinger) {
      canvas.drawLine(
        Offset(cx + 24, floorY - 18),
        Offset(cx + 28, floorY - 26 - fingerLift * 0.4),
        accentPaint..strokeWidth = 2.6,
      );
    }
    limbPaint.strokeWidth = 7.5;
  }

  void _drawWaterMotif(
    Canvas canvas,
    double cx,
    double floorY,
    double t,
    Color primary,
    Color gold,
    bool multiDrops,
  ) {
    final dropPaint = Paint()
      ..color = primary
      ..style = PaintingStyle.fill;
    final ringPaint = Paint()
      ..color = gold.withValues(alpha: 1.0 - t * 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;

    final drops = multiDrops ? [-28.0, 0.0, 28.0] : [0.0];
    for (var i = 0; i < drops.length; i++) {
      final offsetT = (t + i * 0.25) % 1.0;
      final x = cx + drops[i];
      final y = floorY - 82 + offsetT * 62;
      final path = Path()
        ..moveTo(x, y - 14)
        ..quadraticBezierTo(x + 12, y, x, y + 8)
        ..quadraticBezierTo(x - 12, y, x, y - 14);
      canvas.drawPath(path, dropPaint);
    }

    // Ripple on water surface
    final radius = 14 + t * 34;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, floorY - 12),
        width: radius * 2,
        height: radius * 0.45,
      ),
      ringPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SalahPosePainter oldDelegate) {
    return oldDelegate.t != t ||
        oldDelegate.pose != pose ||
        oldDelegate.primary != primary;
  }
}
