part of 'ai_insights_cubit.dart';

enum AiInsightsStatus { initial, loading, loaded, failure }

class AiInsightsState {
  const AiInsightsState({
    this.status = AiInsightsStatus.initial,
    this.teaser,
    this.lockedInsights = const [],
    this.errorMessage,
    this.showPaywall = false,
  });

  static const AiInsightsState initial = AiInsightsState();

  final AiInsightsStatus status;
  final CosmicTeaser? teaser;
  final List<LockedInsight> lockedInsights;
  final String? errorMessage;
  final bool showPaywall;

  AiInsightsState copyWith({
    AiInsightsStatus? status,
    CosmicTeaser? teaser,
    List<LockedInsight>? lockedInsights,
    String? errorMessage,
    bool? showPaywall,
  }) {
    return AiInsightsState(
      status: status ?? this.status,
      teaser: teaser ?? this.teaser,
      lockedInsights: lockedInsights ?? this.lockedInsights,
      errorMessage: errorMessage ?? this.errorMessage,
      showPaywall: showPaywall ?? this.showPaywall,
    );
  }
}
