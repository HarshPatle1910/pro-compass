import 'package:flutter/material.dart';
import '../painters/compass_painter.dart';

/// Telescope compass mode – high contrast white markings on black.
class TelescopeCompass extends StatelessWidget {
  final double heading;

  const TelescopeCompass({super.key, required this.heading});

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
                style: CompassStyle.telescope,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
