import 'package:flutter/material.dart';
import '../painters/compass_painter.dart';

/// Night compass mode – red markings on pure black background.
/// Optimized for low-light usage.
class NightCompass extends StatelessWidget {
  final double heading;

  const NightCompass({super.key, required this.heading});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Center(
        child: AspectRatio(
          aspectRatio: 1,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: CustomPaint(
              painter: CompassPainter(
                heading: heading,
                style: CompassStyle.night,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
