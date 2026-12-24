import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

/// Digital compass mode – large red arrow pointing north,
/// black background, large heading text.
class DigitalCompass extends StatelessWidget {
  final double heading;

  const DigitalCompass({super.key, required this.heading});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Center(
        child: CustomPaint(
          size: const Size(240, 240),
          painter: _DigitalArrowPainter(heading: heading),
        ),
      ),
    );
  }
}

class _DigitalArrowPainter extends CustomPainter {
  final double heading;

  _DigitalArrowPainter({required this.heading});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final arrowSize = math.min(size.width, size.height) * 0.45;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-heading * math.pi / 180);

    // Large red arrow pointing up (north)
    final path = Path()
      ..moveTo(0, -arrowSize)
      ..lineTo(arrowSize * 0.6, arrowSize * 0.5)
      ..lineTo(0, arrowSize * 0.15)
      ..lineTo(-arrowSize * 0.6, arrowSize * 0.5)
      ..close();

    // Shadow
    canvas.drawPath(
      path.shift(const Offset(2, 2)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );

    // Main arrow
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.needleRed
        ..style = PaintingStyle.fill,
    );

    // Highlight edge
    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFFF5252)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DigitalArrowPainter oldDelegate) {
    return oldDelegate.heading != heading;
  }
}
