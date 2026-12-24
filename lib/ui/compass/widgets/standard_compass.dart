import 'package:flutter/material.dart';
import '../painters/compass_painter.dart';

/// Standard compass widget – dark variant with silver ring.
class StandardCompass extends StatelessWidget {
  final double heading;
  final bool lightMode;

  const StandardCompass({
    super.key,
    required this.heading,
    this.lightMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: lightMode ? const Color(0xFFF5F0E6) : Colors.black,
      child: Center(
        child: AspectRatio(
          aspectRatio: 1,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: CustomPaint(
              painter: CompassPainter(
                heading: heading,
                style: lightMode
                    ? CompassStyle.standardLight
                    : CompassStyle.standardDark,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
