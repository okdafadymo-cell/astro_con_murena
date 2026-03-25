// ignore_for_file: prefer_const_constructors

import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: GalaxyPainter(animationValue: _controller.value),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class GalaxyPainter extends CustomPainter {
  GalaxyPainter({required this.animationValue});

  final double animationValue;

  @override
  void paint(Canvas canvas, Size size) {
    // Background
    final bgPaint = Paint()..color = const Color(0xFF0A0015);
    canvas.drawRect(Offset.zero & size, bgPaint);

    final random = Random(42);

    // Small stars
    final starPaint = Paint()..color = Colors.white;
    const starCount = 150;
    for (var i = 0; i < starCount; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      final radius = 0.5 + random.nextDouble() * 2.0; // 0.5 .. 2.5
      final phase = animationValue * 2 * pi + i;
      final pulse = 0.5 + 0.5 * sin(phase);
      final opacity = 0.2 + 0.8 * pulse; // 0.2 .. 1.0
      starPaint.color = Colors.white.withValues(alpha: opacity);
      canvas.drawCircle(Offset(dx, dy), radius, starPaint);
    }

    // Large golden stars with glow
    final glowPaint = Paint()
      ..color = const Color(0xFFF59E0B)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    const largeStarCount = 5;
    for (var i = 0; i < largeStarCount; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      canvas.drawCircle(Offset(dx, dy), 4, glowPaint);
    }

    // Nebulae with radial gradients
    const nebulaCount = 3;
    for (var i = 0; i < nebulaCount; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      final radius = 80 + random.nextDouble() * 70; // 80 .. 150
      final rect = Rect.fromCircle(center: Offset(dx, dy), radius: radius);
      final gradient = RadialGradient(
        colors: const [
          Color(0x226B21A8),
          Color(0x00000000),
        ],
        stops: const [0.0, 1.0],
      );
      final nebulaPaint = Paint()
        ..shader = gradient.createShader(rect)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(dx, dy), radius, nebulaPaint);
    }
  }

  @override
  bool shouldRepaint(covariant GalaxyPainter oldDelegate) {
    return true;
  }
}

