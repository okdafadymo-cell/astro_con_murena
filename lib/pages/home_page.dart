import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/ai_horoscope_service.dart';
import '../widgets/galaxy_background.dart';

const List<Color> _kGradientPrimary = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final name = user?.displayName ?? user?.email ?? 'Anima Stellare';

    return Scaffold(
      drawer: const _SidebarDrawer(),
      body: GalaxyBackground(
        child: SafeArea(
          child: Builder(
              builder: (ctx) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        icon: const Icon(Icons.menu, color: Colors.white),
                        onPressed: () {
                          Scaffold.of(ctx).openDrawer();
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ciao $name',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w300,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Il cosmo ha un messaggio per te oggi.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Zodiac display (center content)
                    if (user != null)
                      Expanded(
                        child: _HomeZodiacDisplay(userId: user.uid),
                      )
                    else
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Accedi per vedere il tuo segno.',
                            style: TextStyle(color: Color(0xFF9CA3AF)),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ),
      ),
    );
  }
}

class _SidebarDrawer extends StatefulWidget {
  const _SidebarDrawer();

  @override
  State<_SidebarDrawer> createState() => _SidebarDrawerState();
}

class _SidebarDrawerState extends State<_SidebarDrawer> {
  int _hoveredIndex = -1;

  @override
  Widget build(BuildContext context) {
    final items = <_SidebarItemData>[
      const _SidebarItemData(
        icon: Icons.person,
        label: 'Profile',
        route: '/profile',
      ),
      const _SidebarItemData(
        icon: Icons.auto_awesome,
        label: 'Con Murena',
        route: '/conmurena',
      ),
      const _SidebarItemData(
        icon: Icons.person_pin,
        label: 'Consulenze con Murena',
        route: '/personal-consultations',
      ),
      const _SidebarItemData(
        icon: Icons.psychology,
        label: 'AI Cosmic Insights',
        route: '/ai-insights',
      ),
      const _SidebarItemData(
        icon: Icons.stars,
        label: 'Daily Horoscope News',
        route: '/horoscope',
      ),
      const _SidebarItemData(
        icon: Icons.groups,
        label: 'Community',
        route: '/community',
      ),
      const _SidebarItemData(
        icon: Icons.info,
        label: 'About',
        route: '/about',
      ),
    ];

    return Drawer(
      child: Container(
        color: Colors.white,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) => const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _kGradientPrimary,
                  ).createShader(bounds),
                  child: const Text(
                    'Navigazione',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final hovered = index == _hoveredIndex;
                    return MouseRegion(
                      onEnter: (_) =>
                          setState(() => _hoveredIndex = index),
                      onExit: (_) =>
                          setState(() => _hoveredIndex = -1),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(context, item.route);
                        },
                        child: AnimatedContainer(
                          duration:
                              const Duration(milliseconds: 180),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: hovered
                                ? const Color(0xFF9B59B6).withValues(alpha: 0.12)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                            border: hovered
                                ? Border.all(
                                    color: const Color(0xFF9B59B6).withValues(alpha: 0.3),
                                    width: 1,
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              AnimatedScale(
                                scale: hovered ? 1.1 : 1.0,
                                duration: const Duration(
                                    milliseconds: 180),
                                child: ShaderMask(
                                  blendMode: BlendMode.srcIn,
                                  shaderCallback: (bounds) =>
                                      const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: _kGradientPrimary,
                                  ).createShader(bounds),
                                  child: Icon(
                                    item.icon,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                item.label,
                                style: const TextStyle(
                                  color: Color(0xFF1a1a2e),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarItemData {
  const _SidebarItemData({
    required this.icon,
    required this.label,
    required this.route,
  });

  final IconData icon;
  final String label;
  final String route;
}

// Sign-specific colors for zodiac circle glow
const Map<String, Color> _zodiacColors = {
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

const Map<String, String> _zodiacSymbols = {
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

class _HomeZodiacDisplay extends StatefulWidget {
  const _HomeZodiacDisplay({required this.userId});

  final String userId;

  @override
  State<_HomeZodiacDisplay> createState() => _HomeZodiacDisplayState();
}

class _HomeZodiacDisplayState extends State<_HomeZodiacDisplay>
    with SingleTickerProviderStateMixin {
  late AnimationController _spinController;

  @override
  void initState() {
    super.initState();
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _spinController.dispose();
    super.dispose();
  }

  Future<DocumentSnapshot<Map<String, dynamic>>?> _getUserDocSafe() async {
    try {
      if (Firebase.apps.isEmpty) return null;
      return await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .get();
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>?>(
      future: _getUserDocSafe(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white54),
          );
        }
        if (!snap.hasData || snap.data == null || !snap.data!.exists) {
          return const Center(
            child: Text(
              'Completa il profilo per vedere il tuo segno.',
              style: TextStyle(color: Color(0xFF9CA3AF)),
            ),
          );
        }
        final data = snap.data!.data()!;
        final sign = data['zodiacSign'] as String? ?? '';
        if (sign.isEmpty) {
          return const Center(
            child: Text(
              'Aggiungi la data di nascita nel profilo.',
              style: TextStyle(color: Color(0xFF9CA3AF)),
            ),
          );
        }

        final color = _zodiacColors[sign] ?? const Color(0xFFA855F7);
        final symbol = _zodiacSymbols[sign] ?? '✦';
        final nameSpaced = sign.split('').join(' '); // "L E O"

        return SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _spinController,
                builder: (context, child) {
                  final t = _spinController.value;
                  final rotation = 6 * math.sin(2 * math.pi * t) * (math.pi / 180);
                  final scale = 1.0 + 0.04 * (0.5 + 0.5 * math.cos(2 * math.pi * t));
                  return Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..rotateZ(rotation)
                      ..scaleByDouble(scale, scale, 1.0, 1.0),
                    child: child,
                  );
                },
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        color.withValues(alpha: 0.9),
                        color.withValues(alpha: 0.4),
                        color.withValues(alpha: 0.1),
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.6),
                        blurRadius: 40,
                        spreadRadius: 0,
                      ),
                      BoxShadow(
                        color: color.withValues(alpha: 0.3),
                        blurRadius: 80,
                        spreadRadius: 0,
                      ),
                      const BoxShadow(
                        color: Color(0x99000000),
                        blurRadius: 60,
                        offset: Offset(0, 20),
                      ),
                      BoxShadow(
                        color: Colors.white.withValues(alpha: 0.2),
                        blurRadius: 8,
                        spreadRadius: 0,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      symbol,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 60,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                nameSpaced,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 16),
              FutureBuilder<Map<String, String>>(
                future: AiHoroscopeService.getHoroscope(sign),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const SizedBox(
                      height: 24,
                      child: Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white54,
                          ),
                        ),
                      ),
                    );
                  }
                  final data = snapshot.data!;
                  final preview = data['preview'] ?? '';
                  if (preview.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return Column(
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 600),
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: child,
                          );
                        },
                        child: Text(
                          preview,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.75),
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      GestureDetector(
                        onTap: () =>
                            Navigator.pushNamed(context, '/horoscope'),
                        child: Container(
                          height: 54,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: _kGradientPrimary,
                              stops: [0.0, 0.35, 0.7, 1.0],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF9B59B6)
                                    .withValues(alpha: 0.45),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text(
                              'Unlock Full Reading',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
