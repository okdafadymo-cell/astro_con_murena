import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cosmic_teaser.dart';
import '../../domain/entities/locked_insight.dart';
import '../cubit/ai_insights_cubit.dart';
import '../../../../widgets/galaxy_background.dart';

const _kGradientColors = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

/// AI Cosmic Teaser + locked insights. CTA opens paywall.
class AiInsightsPage extends StatelessWidget {
  const AiInsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _AiInsightsView();
  }
}

class _AiInsightsView extends StatelessWidget {
  const _AiInsightsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GalaxyBackground(
        child: SafeArea(
          child: BlocConsumer<AiInsightsCubit, AiInsightsState>(
            listener: (context, state) {
              if (state.showPaywall) {
                Navigator.pushNamed(context, '/paywall');
                context.read<AiInsightsCubit>().hidePaywall();
              }
            },
            builder: (context, state) {
              if (state.status == AiInsightsStatus.initial) {
                context.read<AiInsightsCubit>().loadTeaser();
                return const Center(child: CircularProgressIndicator(color: Colors.white54));
              }
              if (state.status == AiInsightsStatus.loading && state.teaser == null) {
                return const Center(child: CircularProgressIndicator(color: Colors.white54));
              }
              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (state.teaser != null) _TeaserCard(teaser: state.teaser!),
                    const SizedBox(height: 24),
                    _LockedSection(insights: state.lockedInsights),
                    const SizedBox(height: 24),
                    _UnlockCta(onTap: () => context.read<AiInsightsCubit>().showPaywall()),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TeaserCard extends StatelessWidget {
  const _TeaserCard({required this.teaser});

  final CosmicTeaser teaser;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF9B59B6).withValues(alpha: 0.2),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Text(
            teaser.text,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.95),
              fontSize: 16,
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}

class _LockedSection extends StatelessWidget {
  const _LockedSection({required this.insights});

  final List<LockedInsight> insights;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Unlock your full cosmic reading',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 12),
              ...insights.map((i) => _LockedTile(
                    label: i.category.label,
                    onTap: () => Navigator.pushNamed(context, '/paywall'),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

class _LockedTile extends StatelessWidget {
  const _LockedTile({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.lock_outline, size: 18, color: Colors.white.withValues(alpha: 0.5)),
                const SizedBox(width: 10),
                Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 14)),
                const Spacer(),
                Icon(Icons.arrow_forward_ios, size: 12, color: Colors.white.withValues(alpha: 0.5)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UnlockCta extends StatelessWidget {
  const _UnlockCta({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: _kGradientColors,
            stops: [0.0, 0.35, 0.7, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF9B59B6).withValues(alpha: 0.45),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            'Unlock Full Cosmic Insight',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
