import 'dart:math' as math;

import 'package:flutter/material.dart';

class HomeCosmicBackground extends StatefulWidget {
  const HomeCosmicBackground({super.key});

  @override
  State<HomeCosmicBackground> createState() => _HomeCosmicBackgroundState();
}

class _HomeCosmicBackgroundState extends State<HomeCosmicBackground>
    with TickerProviderStateMixin {
  late AnimationController _nebulaController;
  late AnimationController _shootingController;

  @override
  void initState() {
    super.initState();
    _nebulaController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();
    _shootingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5500),
    )..repeat();
  }

  @override
  void dispose() {
    _nebulaController.dispose();
    _shootingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_nebulaController, _shootingController]),
      builder: (context, child) {
        return CustomPaint(
          painter: _HomeCosmicPainter(
            nebulaT: _nebulaController.value,
            shootingT: _shootingController.value,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class _HomeCosmicPainter extends CustomPainter {
  _HomeCosmicPainter({required this.nebulaT, required this.shootingT});

  final double nebulaT;
  final double shootingT;

  static final _rnd = math.Random(12345);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // Layer 1 - Deep space base
    const baseGradient = RadialGradient(
      colors: [Color(0xFF0d0221), Color(0xFF000000)],
      center: Alignment.center,
      radius: 1.0,
    );
    canvas.drawRect(rect, Paint()..shader = baseGradient.createShader(rect));

    // Layer 2 - Nebula clouds (3-4 blobs, morphing)
    final nebulaColors = [
      const Color(0x26881C87), // rgba(88, 28, 135, 0.15)
      const Color(0x331E1B4B), // rgba(30, 27, 75, 0.2)
      const Color(0x1A7C3AED), // rgba(124, 58, 237, 0.1)
      const Color(0x22881C87),
    ];
    final centers = [
      Offset(size.width * 0.2, size.height * 0.3),
      Offset(size.width * 0.8, size.height * 0.2),
      Offset(size.width * 0.5, size.height * 0.7),
      Offset(size.width * 0.7, size.height * 0.6),
    ];
    final radii = [size.width * 0.5, size.width * 0.45, size.width * 0.4, size.width * 0.35];
    for (int i = 0; i < 4; i++) {
      final phase = nebulaT * 2 * math.pi + i * 1.5;
      final scale = 0.85 + 0.15 * math.sin(phase);
      final blobPaint = Paint()
        ..color = nebulaColors[i]
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80);
      canvas.drawCircle(
        centers[i],
        radii[i] * scale,
        blobPaint,
      );
    }

    // Layer 3 - Planet silhouettes (2-3 blurred circles, slow drift)
    final drift = 2.0 * math.sin(nebulaT * 2 * math.pi);
    _drawPlanet(canvas, size, Offset(size.width * 0.1 + drift, size.height * 0.75), 120, 0.12);
    _drawPlanet(canvas, size, Offset(size.width * 0.88 + drift * 0.5, size.height * 0.15), 90, 0.1);
    _drawPlanet(canvas, size, Offset(size.width * 0.82, size.height * 0.82 + drift * 0.7), 70, 0.08);

    // Layer 4 - Stars (3 layers)
    _drawStarLayer(canvas, size, 150, 1.0, 0.4, 8, nebulaT);
    _drawStarLayer(canvas, size, 80, 1.5, 0.6, 5, nebulaT);
    _drawStarLayer(canvas, size, 40, 2.0, 0.8, 3, nebulaT);

    // Layer 5 - Shooting meteor (1.5s every 5.5s cycle)
    if (shootingT < 1.5 / 5.5) {
      final progress = shootingT / (1.5 / 5.5);
      final cycle = (shootingT * 5.5).floor();
      final meteorRnd = math.Random(cycle + 5000);
      final startX = size.width * (0.1 + meteorRnd.nextDouble() * 0.6);
      final startY = size.height * (meteorRnd.nextDouble() * 0.5);
      final endX = startX - 120;
      final endY = startY - 60;
      final x = startX + (endX - startX) * progress;
      final y = startY + (endY - startY) * progress;
      final alpha = 1.0 - progress;
      final tailPaint = Paint()
        ..color = Colors.white.withValues(alpha: alpha * 0.8)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(Offset(x, y), Offset(x - 40, y - 15), tailPaint);
    }
  }

  void _drawPlanet(Canvas canvas, Size size, Offset center, double radius, double alpha) {
    final paint = Paint()
      ..color = const Color(0xFF6B21A8).withValues(alpha: alpha)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 25);
    canvas.drawCircle(center, radius, paint);
    final borderPaint = Paint()
      ..color = const Color(0xFF4C1D95).withValues(alpha: alpha * 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius, borderPaint);
  }

  void _drawStarLayer(Canvas canvas, Size size, int count, double dotSize, double baseAlpha, double cycleSec, double t) {
    final phase = (t * 2 * math.pi) / cycleSec;
    for (int i = 0; i < count; i++) {
      final x = (_rnd.nextDouble() * size.width + t * 20) % (size.width + 10) - 5;
      final y = (_rnd.nextDouble() * size.height + t * 8) % (size.height + 10) - 5;
      final twinkle = 0.5 + 0.5 * math.sin(phase + i * 0.3);
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: baseAlpha * twinkle)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(x, y), dotSize, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _HomeCosmicPainter old) =>
      old.nebulaT != nebulaT || old.shootingT != shootingT;
}
