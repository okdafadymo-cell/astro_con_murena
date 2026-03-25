part of 'cosmic_score_cubit.dart';

class CosmicScoreState {
  const CosmicScoreState.initial() : this._(status: CosmicScoreStatus.initial, score: null);
  const CosmicScoreState.loading() : this._(status: CosmicScoreStatus.loading, score: null);
  const CosmicScoreState.loaded(CosmicEnergyScore s) : this._(status: CosmicScoreStatus.loaded, score: s);
  const CosmicScoreState.failure(String msg) : this._(status: CosmicScoreStatus.failure, errorMessage: msg, score: null);

  const CosmicScoreState._({
    required this.status,
    this.score,
    this.errorMessage,
  });

  final CosmicScoreStatus status;
  final CosmicEnergyScore? score;
  final String? errorMessage;
}

enum CosmicScoreStatus { initial, loading, loaded, failure }
