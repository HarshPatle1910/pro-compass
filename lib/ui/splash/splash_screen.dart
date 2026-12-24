import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

/// Animated splash screen displayed once on app start.
/// Spins a compass needle, fades in the app name, then routes to home.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _needleCtrl;
  late AnimationController _fadeCtrl;
  late AnimationController _scaleCtrl;

  late Animation<double> _needleAnim;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    // Needle spin
    _needleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _needleAnim = CurvedAnimation(
      parent: _needleCtrl,
      curve: Curves.elasticOut,
    );

    // Text fade in
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);

    // Logo scale
    _scaleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scaleAnim = CurvedAnimation(parent: _scaleCtrl, curve: Curves.easeOutBack);

    _runSequence();
  }

  Future<void> _runSequence() async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;
    _scaleCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    _needleCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    _fadeCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  void dispose() {
    _needleCtrl.dispose();
    _fadeCtrl.dispose();
    _scaleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Animated compass logo
            ScaleTransition(
              scale: _scaleAnim,
              child: SizedBox(
                width: 140,
                height: 140,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outer ring
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.cyanAccent.withValues(alpha: 0.3),
                          width: 1.5,
                        ),
                        gradient: RadialGradient(
                          colors: [
                            AppColors.darkNavyCard,
                            AppColors.darkNavy,
                          ],
                        ),
                      ),
                    ),
                    // Inner ring
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.cyanAccent.withValues(alpha: 0.15),
                          width: 1,
                        ),
                      ),
                    ),
                    // Spinning needle
                    AnimatedBuilder(
                      animation: _needleAnim,
                      builder: (_, _) {
                        final angle = _needleAnim.value * math.pi * 2 * 1.5;
                        return Transform.rotate(
                          angle: angle,
                          child: CustomPaint(
                            size: const Size(80, 80),
                            painter: _NeedlePainter(),
                          ),
                        );
                      },
                    ),
                    // Center dot
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.cyanAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // App name
            FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                children: [
                  Text(
                    (AppLocalizations.of(context)?.appTitle ?? 'ProCompass')
                        .toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppLocalizations.of(context)?.appTagline ??
                        'Accurate & Digital',
                    style: TextStyle(
                      color: AppColors.cyanAccent.withValues(alpha: 0.8),
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),

            // Loading dot
            FadeTransition(
              opacity: _fadeAnim,
              child: SizedBox(
                width: 32,
                height: 4,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 800),
                  builder: (_, v, _) => LinearProgressIndicator(
                    value: v,
                    backgroundColor:
                        AppColors.cyanAccent.withValues(alpha: 0.15),
                    valueColor:
                        const AlwaysStoppedAnimation(AppColors.cyanAccent),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NeedlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final half = size.height / 2;

    // Red (north) half
    final redPaint = Paint()
      ..color = AppColors.needleRed
      ..style = PaintingStyle.fill;
    final redPath = Path()
      ..moveTo(center.dx, center.dy - half * 0.9)
      ..lineTo(center.dx - 5, center.dy)
      ..lineTo(center.dx + 5, center.dy)
      ..close();
    canvas.drawPath(redPath, redPaint);

    // White (south) half
    final whitePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..style = PaintingStyle.fill;
    final whitePath = Path()
      ..moveTo(center.dx, center.dy + half * 0.9)
      ..lineTo(center.dx - 5, center.dy)
      ..lineTo(center.dx + 5, center.dy)
      ..close();
    canvas.drawPath(whitePath, whitePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
