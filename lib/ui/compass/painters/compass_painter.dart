import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Configuration for compass visual appearance.
/// Used to render different compass modes with a single painter.
class CompassStyle {
  final Color ringColor;
  final Color ringInnerColor;
  final Color backgroundColor;
  final Color tickColor;
  final Color majorTickColor;
  final Color labelColor;
  final Color northLabelColor;
  final Color needleNorthColor;
  final Color needleSouthColor;
  final Color centerDotColor;
  final Color degreeTextColor;
  final double ringWidthRatio; // as fraction of radius
  final bool showDegreeNumbers;
  final bool showMinorTicks;
  final bool showStarRose;
  final bool showWorldMap;
  final bool isTransparentCamera;

  const CompassStyle({
    this.ringColor = const Color(0xFFBDBDBD),
    this.ringInnerColor = const Color(0xFF2A2A2A),
    this.backgroundColor = Colors.transparent,
    this.tickColor = const Color(0xFF9E9E9E),
    this.majorTickColor = const Color(0xFFFFFFFF),
    this.labelColor = const Color(0xFFFFFFFF),
    this.northLabelColor = const Color(0xFFE53935),
    this.needleNorthColor = const Color(0xFFE53935),
    this.needleSouthColor = const Color(0xFFE0E0E0),
    this.centerDotColor = const Color(0xFFFFFFFF),
    this.degreeTextColor = const Color(0xFFBDBDBD),
    this.ringWidthRatio = 0.08,
    this.showDegreeNumbers = true,
    this.showMinorTicks = true,
    this.showStarRose = false,
    this.showWorldMap = false,
    this.isTransparentCamera = false,
  });

  /// Standard dark mode (silver ring, black face).
  static const CompassStyle standardDark = CompassStyle(
    ringColor: Color(0xFF888888),
    ringInnerColor: Color(0xFF1A1A1A),
    tickColor: Color(0xFF888888),
    majorTickColor: Color(0xFFCCCCCC),
    labelColor: Color(0xFFFFFFFF),
    northLabelColor: Color(0xFFE53935),
    needleNorthColor: Color(0xFFE53935),
    needleSouthColor: Color(0xFFE0E0E0),
    centerDotColor: Color(0xFFBBBBBB),
    degreeTextColor: Color(0xFF999999),
    ringWidthRatio: 0.07,
    showStarRose: true,
  );

  /// Standard light mode (orange/brown ring, light face).
  static const CompassStyle standardLight = CompassStyle(
    ringColor: Color(0xFFC88A3C),
    ringInnerColor: Color(0xFFF5F0E6),
    tickColor: Color(0xFF555555),
    majorTickColor: Color(0xFF333333),
    labelColor: Color(0xFF222222),
    northLabelColor: Color(0xFFE53935),
    needleNorthColor: Color(0xFFE53935),
    needleSouthColor: Color(0xFF42A5F5),
    centerDotColor: Color(0xFFFFFFFF),
    degreeTextColor: Color(0xFF444444),
    ringWidthRatio: 0.07,
    showStarRose: true,
  );

  /// Telescope mode (high contrast, white ring on black).
  static const CompassStyle telescope = CompassStyle(
    ringColor: Color(0xFF555555),
    ringInnerColor: Color(0xFF0A0A0A),
    tickColor: Color(0xFFAAAAAA),
    majorTickColor: Color(0xFFFFFFFF),
    labelColor: Color(0xFFFFFFFF),
    northLabelColor: Color(0xFFE53935),
    needleNorthColor: Color(0xFFE53935),
    needleSouthColor: Color(0xFFBDBDBD),
    centerDotColor: Color(0xFFBBBBBB),
    degreeTextColor: Color(0xFFBBBBBB),
    ringWidthRatio: 0.06,
    showMinorTicks: true,
  );

  /// Night mode (red on black).
  static const CompassStyle night = CompassStyle(
    ringColor: Color(0xFF882222),
    ringInnerColor: Color(0xFF0A0000),
    tickColor: Color(0xFF993333),
    majorTickColor: Color(0xFFCC3333),
    labelColor: Color(0xFFCC3333),
    northLabelColor: Color(0xFFCC3333),
    needleNorthColor: Color(0xFFE53935),
    needleSouthColor: Color(0xFF888888),
    centerDotColor: Color(0xFFCC3333),
    degreeTextColor: Color(0xFF993333),
    ringWidthRatio: 0.06,
    showMinorTicks: true,
  );

  /// Map mode: Translucent dark ring, 100% transparent center so OpenStreetMap details are visible.
  static const CompassStyle map = CompassStyle(
    ringColor: Color(0x66000000),
    ringInnerColor: Colors.transparent,
    tickColor: Color(0xFFEEEEEE),
    majorTickColor: Color(0xFFFFFFFF),
    labelColor: Color(0xFFFFFFFF),
    northLabelColor: Color(0xFFFF3B30),
    needleNorthColor: Color(0xFFFF3B30),
    needleSouthColor: Color(0xFF42A5F5),
    centerDotColor: Color(0xFFFFFFFF),
    degreeTextColor: Color(0xFFF0F0F0),
    ringWidthRatio: 0.12,
    showMinorTicks: true,
    isTransparentCamera: true,
  );

  /// Satellite mode: Translucent dark ring, 100% transparent center so Satellite imagery is visible.
  static const CompassStyle satellite = CompassStyle(
    ringColor: Color(0x66000000),
    ringInnerColor: Colors.transparent,
    tickColor: Color(0xFFEEEEEE),
    majorTickColor: Color(0xFFFFFFFF),
    labelColor: Color(0xFFFFFFFF),
    northLabelColor: Color(0xFFFF3B30),
    needleNorthColor: Color(0xFFFF3B30),
    needleSouthColor: Color(0xFF42A5F5),
    centerDotColor: Color(0xFFFFFFFF),
    degreeTextColor: Color(0xFFF0F0F0),
    ringWidthRatio: 0.12,
    showMinorTicks: true,
    isTransparentCamera: true,
  );

  /// Camera mode: Completely transparent center so the camera feed is 100% visible.
  /// Semi-transparent frosted ring band with shadow effects so markings are
  /// crystal clear in both bright light and dark environments.
  static const CompassStyle camera = CompassStyle(
    ringColor: Color(0x66000000), // 40% translucent dark backdrop under ticks
    ringInnerColor: Colors.transparent, // 100% TRANSPARENT CENTER
    tickColor: Color(0xFFEEEEEE),
    majorTickColor: Color(0xFFFFFFFF),
    labelColor: Color(0xFFFFFFFF),
    northLabelColor: Color(0xFFFF3B30),
    needleNorthColor: Color(0xFFFF3B30),
    needleSouthColor: Color(0xFFF5F5F7),
    centerDotColor: Color(0xFFFFFFFF),
    degreeTextColor: Color(0xFFF0F0F0),
    ringWidthRatio: 0.16,
    showMinorTicks: true,
    isTransparentCamera: true,
  );
}

/// Custom painter that draws a full compass dial with ring, ticks, labels,
/// and directional needle.
class CompassPainter extends CustomPainter {
  final double heading; // degrees, 0 = north
  final CompassStyle style;

  CompassPainter({
    required this.heading,
    this.style = CompassStyle.standardDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 * 0.88;
    final ringWidth = radius * style.ringWidthRatio;
    final innerRadius = radius - ringWidth;

    // Rotate canvas by heading (compass dial rotates, needle stays fixed)
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-heading * math.pi / 180);

    // 1. Draw outer ring band
    if (style.ringColor != Colors.transparent && style.ringColor.a > 0) {
      final ringPaint = Paint()
        ..color = style.ringColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = ringWidth;
      canvas.drawCircle(Offset.zero, radius - ringWidth / 2, ringPaint);
    }

    // Outer & inner rim borders for transparent camera mode
    if (style.isTransparentCamera) {
      // Outer border stroke
      canvas.drawCircle(
        Offset.zero,
        radius,
        Paint()
          ..color = const Color(0x99FFFFFF)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
      // Inner border stroke
      canvas.drawCircle(
        Offset.zero,
        innerRadius,
        Paint()
          ..color = const Color(0x66FFFFFF)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0,
      );
    }

    // 2. Draw inner fill only if non-transparent
    if (style.ringInnerColor != Colors.transparent &&
        style.ringInnerColor.a > 0) {
      final innerPaint = Paint()
        ..color = style.ringInnerColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset.zero, innerRadius, innerPaint);
    }

    // 3. Draw world map if satellite mode
    if (style.showWorldMap) {
      _drawWorldMap(canvas, innerRadius * 0.85);
    }

    // 4. Draw star rose if standard mode
    if (style.showStarRose) {
      _drawStarRose(canvas, innerRadius * 0.45);
    }

    // 5. Draw tick marks
    _drawTicks(canvas, radius, ringWidth, innerRadius);

    // 6. Draw cardinal labels
    _drawCardinalLabels(canvas, innerRadius * 0.78);

    // 7. Draw degree numbers
    if (style.showDegreeNumbers) {
      _drawDegreeNumbers(canvas, innerRadius * 0.9);
    }

    canvas.restore();

    // 8. Draw center reticle in camera mode
    if (style.isTransparentCamera) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      _drawCameraReticle(canvas, innerRadius * 0.25);
      canvas.restore();
    }

    // 9. Draw needle (stays fixed relative to screen)
    canvas.save();
    canvas.translate(center.dx, center.dy);
    _drawNeedle(canvas, innerRadius * 0.65);
    canvas.restore();
  }

  void _drawTicks(
      Canvas canvas, double radius, double ringWidth, double innerRadius) {
    final tickPaint = Paint()..strokeCap = StrokeCap.round;
    final shadowPaint = Paint()
      ..strokeCap = StrokeCap.round
      ..color = Colors.black.withValues(alpha: 0.7);

    for (int i = 0; i < 360; i++) {
      final angle = i * math.pi / 180;
      final isMajor = i % 30 == 0;
      final isMedium = i % 10 == 0;

      if (!style.showMinorTicks && !isMajor && !isMedium) continue;

      double tickLength;
      double tickWidth;
      Color tickColor;

      if (isMajor) {
        tickLength = ringWidth * 2.2;
        tickWidth = 2.0;
        tickColor = style.majorTickColor;
      } else if (isMedium) {
        tickLength = ringWidth * 1.4;
        tickWidth = 1.2;
        tickColor = style.tickColor;
      } else {
        tickLength = ringWidth * 0.8;
        tickWidth = 0.7;
        tickColor = style.tickColor.withValues(alpha: 0.6);
      }

      final outerPoint = Offset(
        (radius - ringWidth * 0.2) * math.cos(angle - math.pi / 2),
        (radius - ringWidth * 0.2) * math.sin(angle - math.pi / 2),
      );
      final innerPoint = Offset(
        (radius - ringWidth * 0.2 - tickLength) * math.cos(angle - math.pi / 2),
        (radius - ringWidth * 0.2 - tickLength) * math.sin(angle - math.pi / 2),
      );

      // In camera mode, draw subtle dark backing stroke for high contrast on light backgrounds
      if (style.isTransparentCamera) {
        shadowPaint.strokeWidth = tickWidth + 1.2;
        canvas.drawLine(outerPoint, innerPoint, shadowPaint);
      }

      tickPaint
        ..color = tickColor
        ..strokeWidth = tickWidth;
      canvas.drawLine(outerPoint, innerPoint, tickPaint);
    }
  }

  void _drawCardinalLabels(Canvas canvas, double radius) {
    const cardinals = ['N', 'E', 'S', 'W'];
    const angles = [0.0, 90.0, 180.0, 270.0];

    final shadows = style.isTransparentCamera
        ? [
            const Shadow(
              color: Color(0xDD000000),
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ]
        : null;

    for (int i = 0; i < cardinals.length; i++) {
      final angle = angles[i] * math.pi / 180 - math.pi / 2;
      final isNorth = cardinals[i] == 'N';

      final textPainter = TextPainter(
        text: TextSpan(
          text: cardinals[i],
          style: TextStyle(
            color: isNorth ? style.northLabelColor : style.labelColor,
            fontSize: radius * 0.22,
            fontWeight: FontWeight.w700,
            shadows: shadows,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      canvas.save();
      canvas.translate(
        radius * math.cos(angle),
        radius * math.sin(angle),
      );
      // Rotate text to be upright
      canvas.rotate(angles[i] * math.pi / 180);
      textPainter.paint(
        canvas,
        Offset(-textPainter.width / 2, -textPainter.height / 2),
      );
      canvas.restore();
    }
  }

  void _drawDegreeNumbers(Canvas canvas, double radius) {
    final shadows = style.isTransparentCamera
        ? [
            const Shadow(
              color: Color(0xDD000000),
              blurRadius: 3,
              offset: Offset(0, 1),
            ),
          ]
        : null;

    for (int deg = 0; deg < 360; deg += 30) {
      if (deg == 0 || deg == 90 || deg == 180 || deg == 270) continue;

      final angle = deg * math.pi / 180 - math.pi / 2;
      final textPainter = TextPainter(
        text: TextSpan(
          text: deg.toString(),
          style: TextStyle(
            color: style.degreeTextColor,
            fontSize: radius * 0.12,
            fontWeight: FontWeight.w400,
            shadows: shadows,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      canvas.save();
      canvas.translate(
        radius * math.cos(angle),
        radius * math.sin(angle),
      );
      canvas.rotate(deg * math.pi / 180);
      textPainter.paint(
        canvas,
        Offset(-textPainter.width / 2, -textPainter.height / 2),
      );
      canvas.restore();
    }
  }

  void _drawCameraReticle(Canvas canvas, double size) {
    final reticlePaint = Paint()
      ..color = const Color(0x88FFFFFF)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final darkPaint = Paint()
      ..color = const Color(0x88000000)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    const gap = 14.0;

    // Crosshair lines with gap in center
    // Horizontal
    canvas.drawLine(Offset(-size, 0), const Offset(-gap, 0), darkPaint);
    canvas.drawLine(Offset(-size, 0), const Offset(-gap, 0), reticlePaint);
    canvas.drawLine(const Offset(gap, 0), Offset(size, 0), darkPaint);
    canvas.drawLine(const Offset(gap, 0), Offset(size, 0), reticlePaint);

    // Vertical
    canvas.drawLine(Offset(0, -size), const Offset(0, -gap), darkPaint);
    canvas.drawLine(Offset(0, -size), const Offset(0, -gap), reticlePaint);
    canvas.drawLine(const Offset(0, gap), Offset(0, size), darkPaint);
    canvas.drawLine(const Offset(0, gap), Offset(0, size), reticlePaint);
  }

  void _drawNeedle(Canvas canvas, double length) {
    final needleWidth = length * 0.12;

    // North needle (red)
    final northPath = Path()
      ..moveTo(0, -length)
      ..lineTo(-needleWidth, 0)
      ..lineTo(needleWidth, 0)
      ..close();

    // South needle (white/silver)
    final southPath = Path()
      ..moveTo(0, length)
      ..lineTo(-needleWidth, 0)
      ..lineTo(needleWidth, 0)
      ..close();

    // Drop shadow for high visibility against both dark & light camera backgrounds
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    canvas.drawPath(northPath.shift(const Offset(0, 1.5)), shadowPaint);
    canvas.drawPath(southPath.shift(const Offset(0, 1.5)), shadowPaint);

    // Draw North needle
    canvas.drawPath(
      northPath,
      Paint()..color = style.needleNorthColor,
    );

    // Draw South needle
    canvas.drawPath(
      southPath,
      Paint()..color = style.needleSouthColor,
    );

    // Outline needle for crisp borders
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = const Color(0x55000000);
    canvas.drawPath(northPath, borderPaint);
    canvas.drawPath(southPath, borderPaint);

    // Center pivot dot
    canvas.drawCircle(
      Offset.zero,
      needleWidth * 0.8,
      Paint()..color = style.centerDotColor,
    );
    canvas.drawCircle(
      Offset.zero,
      needleWidth * 0.4,
      Paint()
        ..color = (style.ringInnerColor == Colors.transparent
            ? const Color(0xAA111122)
            : style.ringInnerColor),
    );
  }

  void _drawStarRose(Canvas canvas, double radius) {
    final paint = Paint()
      ..color = style.tickColor.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 8; i++) {
      final angle = i * math.pi / 4;
      final outerR = i % 2 == 0 ? radius : radius * 0.5;

      final tipAngle = angle;
      final leftAngle = angle - math.pi / 16;
      final rightAngle = angle + math.pi / 16;

      final starPath = Path();
      starPath.moveTo(0, 0);
      starPath.lineTo(
        outerR * math.cos(leftAngle - math.pi / 2),
        outerR * math.sin(leftAngle - math.pi / 2),
      );
      starPath.lineTo(
        outerR * math.cos(tipAngle - math.pi / 2),
        outerR * math.sin(tipAngle - math.pi / 2),
      );
      starPath.lineTo(
        outerR * math.cos(rightAngle - math.pi / 2),
        outerR * math.sin(rightAngle - math.pi / 2),
      );
      starPath.close();

      canvas.drawPath(starPath, paint);
    }
  }

  void _drawWorldMap(Canvas canvas, double radius) {
    final paint = Paint()
      ..color = style.labelColor.withValues(alpha: 0.06)
      ..style = PaintingStyle.fill;

    // Abstract continent shapes
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-radius * 0.35, -radius * 0.2),
        width: radius * 0.4,
        height: radius * 0.35,
      ),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(radius * 0.1, 0),
        width: radius * 0.25,
        height: radius * 0.6,
      ),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(radius * 0.35, -radius * 0.15),
        width: radius * 0.45,
        height: radius * 0.35,
      ),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(radius * 0.4, radius * 0.35),
        width: radius * 0.2,
        height: radius * 0.15,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CompassPainter oldDelegate) {
    return oldDelegate.heading != heading || oldDelegate.style != style;
  }
}
