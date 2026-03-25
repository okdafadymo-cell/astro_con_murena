import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cosmic_energy_score.dart';
import '../../domain/repositories/cosmic_score_repository.dart';

part 'cosmic_score_state.dart';

class CosmicScoreCubit extends Cubit<CosmicScoreState> {
  CosmicScoreCubit(this._repo) : super(const CosmicScoreState.initial());

  final CosmicScoreRepository _repo;

  Future<void> loadTodayScore() async {
    emit(const CosmicScoreState.loading());
    try {
      final score = await _repo.getTodayScore();
      emit(CosmicScoreState.loaded(score));
    } catch (e) {
      emit(CosmicScoreState.failure(e.toString()));
    }
  }
}
