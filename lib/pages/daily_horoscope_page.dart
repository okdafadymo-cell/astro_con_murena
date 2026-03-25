import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../services/gemini_service.dart';
import '../widgets/galaxy_background.dart';

const _kGradientColors = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

class DailyHoroscopePage extends StatefulWidget {
  const DailyHoroscopePage({super.key});

  @override
  State<DailyHoroscopePage> createState() => _DailyHoroscopePageState();
}

class _DailyHoroscopePageState extends State<DailyHoroscopePage> {
  static const Map<String, Map<String, String>> _fallbackData = {
    'Aries': {
      'horoscope': 'Bold energy surrounds you.',
      'lucky_number': '7',
      'lucky_color': 'Red',
      'mood': 'Energetic',
      'symbol': '♈',
    },
    'Taurus': {
      'horoscope': 'Stability guides your path.',
      'lucky_number': '4',
      'lucky_color': 'Green',
      'mood': 'Calm',
      'symbol': '♉',
    },
    'Gemini': {
      'horoscope': 'Your words carry magic today.',
      'lucky_number': '5',
      'lucky_color': 'Yellow',
      'mood': 'Curious',
      'symbol': '♊',
    },
    'Cancer': {
      'horoscope': 'Trust your intuition deeply.',
      'lucky_number': '2',
      'lucky_color': 'Silver',
      'mood': 'Sensitive',
      'symbol': '♋',
    },
    'Leo': {
      'horoscope': 'Your light shines brightest.',
      'lucky_number': '1',
      'lucky_color': 'Gold',
      'mood': 'Confident',
      'symbol': '♌',
    },
    'Virgo': {
      'horoscope': 'Details reveal your power.',
      'lucky_number': '6',
      'lucky_color': 'Navy',
      'mood': 'Focused',
      'symbol': '♍',
    },
    'Libra': {
      'horoscope': 'Harmony flows naturally to you.',
      'lucky_number': '6',
      'lucky_color': 'Pink',
      'mood': 'Balanced',
      'symbol': '♎',
    },
    'Scorpio': {
      'horoscope': 'Deep transformation awaits.',
      'lucky_number': '8',
      'lucky_color': 'Black',
      'mood': 'Intense',
      'symbol': '♏',
    },
    'Sagittarius': {
      'horoscope': 'Adventure calls your name.',
      'lucky_number': '3',
      'lucky_color': 'Purple',
      'mood': 'Free',
      'symbol': '♐',
    },
    'Capricorn': {
      'horoscope': 'Your discipline builds empires.',
      'lucky_number': '8',
      'lucky_color': 'Brown',
      'mood': 'Determined',
      'symbol': '♑',
    },
    'Aquarius': {
      'horoscope': 'Innovation flows through you.',
      'lucky_number': '11',
      'lucky_color': 'Cyan',
      'mood': 'Creative',
      'symbol': '♒',
    },
    'Pisces': {
      'horoscope': 'Dreams become your reality.',
      'lucky_number': '7',
      'lucky_color': 'Lavender',
      'mood': 'Dreamy',
      'symbol': '♓',
    },
  };

  static const Map<String, Color> _signColors = {
    'Aries': Color(0xFFFF6B6B),
    'Taurus': Color(0xFF4ECDC4),
    'Gemini': Color(0xFFFFE66D),
    'Cancer': Color(0xFFC9B1FF),
    'Leo': Color(0xFFFF9F43),
    'Virgo': Color(0xFF26de81),
    'Libra': Color(0xFFFD79A8),
    'Scorpio': Color(0xFF6C5CE7),
    'Sagittarius': Color(0xFFE17055),
    'Capricorn': Color(0xFF74B9FF),
    'Aquarius': Color(0xFF00CEC9),
    'Pisces': Color(0xFFA29BFE),
  };

  static const Map<String, String> _symbols = {
    'Aries': '♈',
    'Taurus': '♉',
    'Gemini': '♊',
    'Cancer': '♋',
    'Leo': '♌',
    'Virgo': '♍',
    'Libra': '♎',
    'Scorpio': '♏',
    'Sagittarius': '♐',
    'Capricorn': '♑',
    'Aquarius': '♒',
    'Pisces': '♓',
  };

  final Map<String, Map<String, String>> _horoscopeData = {};

  @override
  void initState() {
    super.initState();
    _loadAllHoroscopes();
  }

  Future<void> _loadAllHoroscopes() async {
    for (final sign in _fallbackData.keys) {
      try {
        final data = await GeminiService.getHoroscopeWithCache(sign);
        final cardData = <String, String>{
          'horoscope': data['horoscope'] ?? _fallbackData[sign]!['horoscope']!,
          'lucky_number': data['lucky_number'] ?? _fallbackData[sign]!['lucky_number']!,
          'lucky_color': data['lucky_color'] ?? _fallbackData[sign]!['lucky_color']!,
          'mood': data['mood'] ?? _fallbackData[sign]!['mood']!,
          'symbol': _symbols[sign] ?? '✦',
        };
        if (!mounted) return;
        setState(() => _horoscopeData[sign] = cardData);
      } catch (_) {
        // keep fallback
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateStr = DateTime.now().toString().substring(0, 10);
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: null,
      ),
      body: GalaxyBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: _kGradientColors,
                ).createShader(bounds),
                child: const Text(
                  '✨ Daily Cosmic News',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Text(
                dateStr,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 14,
                ),
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  const _HoroscopeBackground(),
                  GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 30,
                  ),
                  itemCount: _fallbackData.length,
                  itemBuilder: (context, index) {
                    final sign = _fallbackData.keys.elementAt(index);
                    final data = _horoscopeData[sign] ?? _fallbackData[sign]!;
                    final color = _signColors[sign] ?? Colors.purple;
                    return _ZodiacCircleCard(
                      sign: sign,
                      data: data,
                      color: color,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }
}

class _ZodiacCircleCard extends StatefulWidget {
  const _ZodiacCircleCard({
    required this.sign,
    required this.data,
    required this.color,
  });

  final String sign;
  final Map<String, String> data;
  final Color color;

  @override
  State<_ZodiacCircleCard> createState() => _ZodiacCircleCardState();
}

class _ZodiacCircleCardState extends State<_ZodiacCircleCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _rotationController,
          builder: (context, child) {
            return Transform.rotate(
              angle: _rotationController.value * 2 * 3.14159,
              child: child,
            );
          },
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-0.3, -0.3),
                colors: [
                  widget.color.withValues(alpha: 0.95),
                  widget.color.withValues(alpha: 0.5),
                  Colors.black.withValues(alpha: 0.85),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.color.withValues(alpha: 0.7),
                  blurRadius: 25,
                  spreadRadius: 3,
                ),
                BoxShadow(
                  color: widget.color.withValues(alpha: 0.3),
                  blurRadius: 50,
                  spreadRadius: 10,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.6),
                  blurRadius: 15,
                  offset: const Offset(5, 8),
                ),
              ],
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.25),
                width: 1.5,
              ),
            ),
            child: Center(
              child: Text(
                widget.data['symbol'] ?? '',
                style: const TextStyle(
                  fontSize: 55,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _GlassInfoPanel(
          sign: widget.sign,
          data: widget.data,
          color: widget.color,
        ),
      ],
    );
  }
}

class _GlassInfoPanel extends StatelessWidget {
  const _GlassInfoPanel({
    required this.sign,
    required this.data,
    required this.color,
  });

  final String sign;
  final Map<String, String> data;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF9B59B6).withValues(alpha: 0.2),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                sign,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                data['horoscope'] ?? '',
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 10,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _kGradientColors,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '🔢 ${data['lucky_number']} ✨ ${data['mood']}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoroscopeBackground extends StatelessWidget {
  const _HoroscopeBackground();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation:
          Listenable.merge([]), // dummy to satisfy AnimatedBuilder signature
      builder: (context, child) {
        return CustomPaint(
          painter: _HoroscopeBgPainter(),
          size: Size.infinite,
        );
      },
    );
  }
}

class _HoroscopeBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    const bg = LinearGradient(
      colors: [
        Color(0xFF0a0a1a),
        Color(0xFF0a0a1a),
        Color(0xFF0a0a1a),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
    canvas.drawRect(rect, Paint()..shader = bg.createShader(rect));

    const milky = LinearGradient(
      colors: [
        Color(0x22FFFFFF),
        Color(0x66FFFFFF),
        Color(0x22FFFFFF),
      ],
      begin: Alignment(-1, -0.2),
      end: Alignment(1, 0.2),
    );
    final milkyRect =
        Rect.fromLTWH(0, size.height * 0.2, size.width, size.height * 0.2);
    canvas.save();
    canvas.transform(Matrix4.rotationZ(-0.2).storage);
    canvas.drawRect(
      milkyRect,
      Paint()..shader = milky.createShader(milkyRect),
    );
    canvas.restore();

    final rand = Random(11);
    final starPaint = Paint()..color = const Color(0xFFFFFFFF);
    for (var i = 0; i < 180; i++) {
      final dx = rand.nextDouble() * size.width;
      final dy = rand.nextDouble() * size.height;
      final r = rand.nextDouble() * 1.2 + 0.2;
      starPaint.color =
          const Color(0xFFFFFFFF).withValues(alpha: 0.25 + rand.nextDouble() * 0.5);
      canvas.drawCircle(Offset(dx, dy), r, starPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

