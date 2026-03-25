import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cosmic_teaser.dart';
import '../../domain/entities/locked_insight.dart';
import '../../domain/repositories/ai_insights_repository.dart';

part 'ai_insights_state.dart';

class AiInsightsCubit extends Cubit<AiInsightsState> {
  AiInsightsCubit(this._repository) : super(AiInsightsState.initial);

  final AiInsightsRepository _repository;

  Future<void> loadTeaser({
    String? userId,
    String? birthDate,
    String? birthTime,
    String? birthCity,
  }) async {
    emit(state.copyWith(status: AiInsightsStatus.loading));
    try {
      final uid = userId ?? FirebaseAuth.instance.currentUser?.uid;
      final teaser = await _repository.getTeaser(
        userId: uid,
        birthDate: birthDate,
        birthTime: birthTime,
        birthCity: birthCity,
      );
      final locked = await _repository.getLockedInsights();
      emit(state.copyWith(
        status: AiInsightsStatus.loaded,
        teaser: teaser,
        lockedInsights: locked,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AiInsightsStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  void showPaywall() {
    emit(state.copyWith(showPaywall: true));
  }

  void hidePaywall() {
    emit(state.copyWith(showPaywall: false));
  }
}
