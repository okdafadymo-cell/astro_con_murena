import 'dart:math';

import 'package:flutter/material.dart';

class SpaceBackground extends StatefulWidget {
  const SpaceBackground({super.key});

  @override
  State<SpaceBackground> createState() => _SpaceBackgroundState();
}

class _SpaceBackgroundState extends State<SpaceBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _SpacePainter(t: _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _SpacePainter extends CustomPainter {
  _SpacePainter({required this.t});

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    const gradient = RadialGradient(
      colors: [
        Color(0xFF1A0533),
        Color(0xFF000000),
      ],
      center: Alignment(0.0, -0.4),
      radius: 1.2,
    );
    final paint = Paint()..shader = gradient.createShader(rect);
    canvas.drawRect(rect, paint);

    final random = Random(7);
    final starPaint = Paint()..color = Colors.white;
    for (var i = 0; i < 90; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      final r = 0.8 + random.nextDouble() * 1.8;
      final phase = t * 2 * pi + i;
      final alpha = 0.3 + 0.7 * (0.5 + 0.5 * sin(phase));
      starPaint.color = Colors.white.withValues(alpha: alpha);
      canvas.drawCircle(Offset(dx, dy), r, starPaint);
    }

    // Simple shooting star
    final sX = size.width * (0.2 + 0.6 * t);
    final sY = size.height * 0.2;
    final shootPaint = Paint()
      ..color = const Color(0xFFFEF3C7)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(sX, sY),
      Offset(sX - 40, sY - 10),
      shootPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SpacePainter oldDelegate) =>
      oldDelegate.t != t;
}

