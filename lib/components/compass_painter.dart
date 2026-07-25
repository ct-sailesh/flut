import 'dart:math';
import 'package:flutter/material.dart';

class CompassPainter extends CustomPainter {
  final double rotationAngle; // Animation angle
  final double landscapeProgress; // Landscape fade-in progression
  final Color themeColor;

  CompassPainter({
    required this.rotationAngle,
    required this.landscapeProgress,
    required this.themeColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 20);
    final radius = min(size.width, size.height) * 0.35;

    // 1. Draw Compass Outer Ring
    final ringPaint = Paint()
      ..color = themeColor.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0;
    canvas.drawCircle(center, radius, ringPaint);

    final innerRingPaint = Paint()
      ..color = themeColor.withOpacity(0.08)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, innerRingPaint);

    // 2. Save canvas state to rotate the compass dial (ticks and letters)
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotationAngle);

    // Draw Dial Ticks
    final tickPaint = Paint()
      ..color = themeColor.withOpacity(0.5)
      ..strokeWidth = 1.5;
    for (int i = 0; i < 360; i += 15) {
      final angle = i * pi / 180;
      final isMajor = i % 90 == 0;
      final tickLen = isMajor ? 12.0 : 6.0;
      
      final start = Offset((radius - tickLen) * cos(angle), (radius - tickLen) * sin(angle));
      final end = Offset(radius * cos(angle), radius * sin(angle));
      canvas.drawLine(start, end, tickPaint);
    }

    // Draw Cardinal Letters (N, E, S, W)
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    const cardinals = {'N': 270, 'E': 0, 'S': 90, 'W': 180};
    for (var entry in cardinals.entries) {
      final angle = entry.value * pi / 180;
      final textOffset = Offset(
        (radius - 28) * cos(angle),
        (radius - 28) * sin(angle),
      );

      textPainter.text = TextSpan(
        text: entry.key,
        style: TextStyle(
          color: entry.key == 'N' ? Colors.redAccent : themeColor,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      );
      
      textPainter.layout();
      canvas.save();
      // Counter-rotate text so letters stay upright as the compass rotates
      canvas.translate(textOffset.dx, textOffset.dy);
      canvas.rotate(-rotationAngle);
      textPainter.paint(
        canvas,
        Offset(-textPainter.width / 2, -textPainter.height / 2),
      );
      canvas.restore();
    }

    // 3. Draw Needle (static pointing Up/North, dial rotates around it)
    canvas.restore(); // Restore dial rotation

    // Draw Needle Base and Pointer
    final needlePathNorth = Path()
      ..moveTo(center.dx, center.dy - radius + 15)
      ..lineTo(center.dx - 8, center.dy)
      ..lineTo(center.dx, center.dy - 4)
      ..close();
    final needlePaintNorth = Paint()
      ..color = Colors.redAccent
      ..style = PaintingStyle.fill;
    canvas.drawPath(needlePathNorth, needlePaintNorth);

    final needlePathSouth = Path()
      ..moveTo(center.dx, center.dy + radius - 15)
      ..lineTo(center.dx - 8, center.dy)
      ..lineTo(center.dx, center.dy - 4)
      ..close();
    final needlePaintSouth = Paint()
      ..color = themeColor.withOpacity(0.6)
      ..style = PaintingStyle.fill;
    canvas.drawPath(needlePathSouth, needlePaintSouth);

    // Center pivot pin
    canvas.drawCircle(center, 4.0, Paint()..color = Colors.white);
    canvas.drawCircle(center, 2.0, Paint()..color = themeColor);

    // 4. Draw Land / Mountain Horizon curves at the bottom (Fades in based on progress)
    final horizonPaint = Paint()
      ..color = themeColor.withOpacity(0.25 * landscapeProgress)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height - 40 * landscapeProgress)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height - 70 * landscapeProgress,
        size.width * 0.5,
        size.height - 35 * landscapeProgress,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height - 10 * landscapeProgress,
        size.width,
        size.height - 50 * landscapeProgress,
      )
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, horizonPaint);

    // Secondary hill layer
    final horizonPaint2 = Paint()
      ..color = themeColor.withOpacity(0.12 * landscapeProgress)
      ..style = PaintingStyle.fill;

    final path2 = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height - 20 * landscapeProgress)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height - 50 * landscapeProgress,
        size.width * 0.7,
        size.height - 25 * landscapeProgress,
      )
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height - 10 * landscapeProgress,
        size.width,
        size.height - 35 * landscapeProgress,
      )
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path2, horizonPaint2);
  }

  @override
  bool shouldRepaint(covariant CompassPainter oldDelegate) {
    return oldDelegate.rotationAngle != rotationAngle ||
        oldDelegate.landscapeProgress != landscapeProgress ||
        oldDelegate.themeColor != themeColor;
  }
}
