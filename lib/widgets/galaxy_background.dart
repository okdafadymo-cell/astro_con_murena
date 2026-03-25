import 'dart:math' as math;

import 'package:flutter/material.dart';

class GalaxyBackground extends StatefulWidget {
  final Widget child;

  const GalaxyBackground({required this.child, super.key});

  @override
  State<GalaxyBackground> createState() => _GalaxyBackgroundState();
}

class _GalaxyBackgroundState extends State<GalaxyBackground>
    with TickerProviderStateMixin {
  late AnimationController _meteorController;
  final List<_MeteorData> _meteors = [];
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();

    _meteorController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..addListener(_updateMeteors);

    _meteorController.repeat();
    _scheduleMeteors();
  }

  void _scheduleMeteors() {
    Future.delayed(Duration(seconds: _random.nextInt(4) + 3), () {
      if (!mounted) return;
      setState(() {
        _meteors.add(_MeteorData(
          startX: _random.nextDouble(),
          startY: _random.nextDouble() * 0.5,
          angle: math.pi / 4 + (_random.nextDouble() - 0.5) * 0.4,
          speed: 0.12 + _random.nextDouble() * 0.08,
          length: 0.08 + _random.nextDouble() * 0.06,
          opacity: 0.5 + _random.nextDouble() * 0.4,
          progress: 0.0,
          color: _random.nextInt(3) == 0
              ? const Color(0xFFFFE8A0)
              : _random.nextInt(2) == 0
                  ? const Color(0xFFB0D4FF)
                  : Colors.white,
        ));
      });
      _scheduleMeteors();
    });
  }

  void _updateMeteors() {
    if (!mounted) return;
    setState(() {
      for (final meteor in _meteors) {
        meteor.progress += 0.008;
      }
      _meteors.removeWhere((m) => m.progress >= 1.0);
    });
  }

  @override
  void dispose() {
    _meteorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. Galaxy image (falls back to gradient if missing)
        Positioned.fill(
          child: Image.asset(
            'assets/images/galaxy_background.png',
            fit: BoxFit.cover,
            alignment: Alignment.center,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF1a0533), Color(0xFF000000)],
                  ),
                ),
              );
            },
          ),
        ),

        // 2. Subtle dark overlay for readability
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.1),
                  Colors.black.withValues(alpha: 0.4),
                ],
              ),
            ),
          ),
        ),

        // 3. Meteor animation
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _meteorController,
            builder: (context, _) => CustomPaint(
              painter: _MeteorPainter(_meteors),
            ),
          ),
        ),

        // 4. Page content
        widget.child,
      ],
    );
  }
}

// Meteor data model
class _MeteorData {
  final double startX;
  final double startY;
  final double angle;
  final double speed;
  final double length;
  final double opacity;
  final Color color;
  double progress;

  _MeteorData({
    required this.startX,
    required this.startY,
    required this.angle,
    required this.speed,
    required this.length,
    required this.opacity,
    required this.progress,
    required this.color,
  });
}

// Meteor painter
class _MeteorPainter extends CustomPainter {
  _MeteorPainter(this.meteors);

  final List<_MeteorData> meteors;

  @override
  void paint(Canvas canvas, Size size) {
    for (final meteor in meteors) {
      // Calculate fade: appear slowly, disappear slowly
      final double alpha;
      if (meteor.progress < 0.2) {
        alpha = meteor.progress / 0.2;
      } else if (meteor.progress > 0.75) {
        alpha = (1.0 - meteor.progress) / 0.25;
      } else {
        alpha = 1.0;
      }

      final currentX = meteor.startX * size.width +
          math.cos(meteor.angle) * meteor.progress * size.width * meteor.speed * 3;
      final currentY = meteor.startY * size.height +
          math.sin(meteor.angle) * meteor.progress * size.height * meteor.speed * 3;

      final tailX =
          currentX - math.cos(meteor.angle) * meteor.length * size.width;
      final tailY =
          currentY - math.sin(meteor.angle) * meteor.length * size.height;

      // Meteor glow (soft blur behind)
      final glowPaint = Paint()
        ..shader = LinearGradient(
          colors: [
            meteor.color.withValues(alpha: 0.0),
            meteor.color.withValues(alpha: meteor.opacity * alpha * 0.3),
            meteor.color.withValues(alpha: meteor.opacity * alpha * 0.6),
          ],
          stops: const [0.0, 0.5, 1.0],
        ).createShader(
          Rect.fromPoints(Offset(tailX, tailY), Offset(currentX, currentY)),
        )
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
      canvas.drawLine(
          Offset(tailX, tailY), Offset(currentX, currentY), glowPaint);

      // Meteor core (bright sharp line)
      final corePaint = Paint()
        ..shader = LinearGradient(
          colors: [
            meteor.color.withValues(alpha: 0.0),
            meteor.color.withValues(alpha: meteor.opacity * alpha * 0.7),
            meteor.color.withValues(alpha: meteor.opacity * alpha),
          ],
          stops: const [0.0, 0.6, 1.0],
        ).createShader(
          Rect.fromPoints(Offset(tailX, tailY), Offset(currentX, currentY)),
        )
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      canvas.drawLine(
          Offset(tailX, tailY), Offset(currentX, currentY), corePaint);

      // Bright tip at meteor head
      final tipPaint = Paint()
        ..color = Colors.white.withValues(alpha: alpha * 0.9)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
      canvas.drawCircle(Offset(currentX, currentY), 1.5, tipPaint);
    }
  }

  @override
  bool shouldRepaint(_MeteorPainter old) => true;
}
