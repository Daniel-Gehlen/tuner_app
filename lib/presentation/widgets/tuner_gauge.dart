import 'dart:math';
import 'package:flutter/material.dart';

class TunerGauge extends StatelessWidget {
  final double cents;
  final bool inTune;

  const TunerGauge({
    super.key,
    required this.cents,
    required this.inTune,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(300, 200),
      painter: GaugePainter(cents: cents, inTune: inTune),
    );
  }
}

class GaugePainter extends CustomPainter {
  final double cents;
  final bool inTune;

  GaugePainter({required this.cents, required this.inTune});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;

    // Draw background arc
    final paintArc = Paint()
      ..color = Colors.grey.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi,
      pi,
      false,
      paintArc,
    );

    // Draw ticks
    final tickPaint = Paint()..strokeWidth = 2;
    for (int i = -50; i <= 50; i += 10) {
      final angle = pi + (i + 50) / 100 * pi;
      final start = Offset(
        center.dx + (radius - 10) * cos(angle),
        center.dy + (radius - 10) * sin(angle),
      );
      final end = Offset(
        center.dx + radius * cos(angle),
        center.dy + radius * sin(angle),
      );
      
      tickPaint.color = i == 0 ? Colors.green : Colors.white.withValues(alpha: 0.5);
      canvas.drawLine(start, end, tickPaint);
    }

    // Draw needle
    final needlePaint = Paint()
      ..color = inTune ? Colors.green : Colors.red
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final needleAngle = pi + (cents + 50) / 100 * pi;
    final needleEnd = Offset(
      center.dx + (radius - 20) * cos(needleAngle),
      center.dy + (radius - 20) * sin(needleAngle),
    );

    canvas.drawLine(center, needleEnd, needlePaint);

    // Draw center dot
    final dotPaint = Paint()..color = inTune ? Colors.green : Colors.red;
    canvas.drawCircle(center, 8, dotPaint);
  }

  @override
  bool shouldRepaint(covariant GaugePainter oldDelegate) {
    return oldDelegate.cents != cents || oldDelegate.inTune != inTune;
  }
}
