import 'package:flutter/material.dart';

// TODO: Add RevenueCat/payments later

const _kGradientColors = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

/// Premium unlock screen: subscription + one-time purchase.
class PaywallPage extends StatefulWidget {
  const PaywallPage({super.key});

  @override
  State<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends State<PaywallPage> {
  final bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F5),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF5F5FA),
              Color(0xFFEAEAF5),
              Color(0xFFF0EDF8),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
                title: ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: _kGradientColors,
                  ).createShader(bounds),
                  child: const Text('Unlock Premium', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
                backgroundColor: Colors.transparent,
                elevation: 0,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildBullet('Full cosmic insight'),
                      _buildBullet('Personalized astrology analysis'),
                      _buildBullet('Relationship compatibility details'),
                      _buildBullet('Weekly predictions'),
                      _buildBullet('Monthly astrology reports'),
                      const SizedBox(height: 24),
                      Text(
                        'Subscription',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey.shade800),
                      ),
                      const SizedBox(height: 12),
                      _PlanButton(
                        title: '£25 / month',
                        onTap: null,
                        loading: _loading,
                      ),
                      const SizedBox(height: 10),
                      _PlanButton(
                        title: '£270 / year',
                        subtitle: 'Best value',
                        isHighlight: true,
                        onTap: null,
                        loading: _loading,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'One-time',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey.shade800),
                      ),
                      const SizedBox(height: 12),
                      _PlanButton(
                        title: '£5 per single reading',
                        onTap: null,
                        loading: _loading,
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 16),
                        Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 13)),
                      ],
                      const SizedBox(height: 24),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, '/conmurena'),
                        child: ShaderMask(
                          blendMode: BlendMode.srcIn,
                          shaderCallback: (bounds) => const LinearGradient(colors: _kGradientColors).createShader(bounds),
                          child: const Text('Book Astrology Consultation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: null,
                        child: Text(
                          'Restore Purchases',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => const LinearGradient(colors: _kGradientColors).createShader(bounds),
            child: const Icon(Icons.check_circle, size: 20, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(color: Colors.grey.shade700, fontSize: 14))),
        ],
      ),
    );
  }
}

class _PlanButton extends StatelessWidget {
  const _PlanButton({
    required this.title,
    this.subtitle,
    this.isHighlight = false,
    required this.onTap,
    required this.loading,
  });

  final String title;
  final String? subtitle;
  final bool isHighlight;
  final VoidCallback? onTap;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: isHighlight ? const Color(0xFF9B59B6).withValues(alpha: 0.12) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isHighlight ? const Color(0xFF9B59B6).withValues(alpha: 0.4) : Colors.grey.shade200,
            ),
            boxShadow: [
              if (!isHighlight)
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey.shade800)),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(subtitle!, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                    ],
                  ],
                ),
              ),
              if (loading)
                const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
              else
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) => const LinearGradient(colors: _kGradientColors).createShader(bounds),
                  child: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
