import '../../domain/entities/cosmic_energy_score.dart';
import '../../domain/repositories/cosmic_score_repository.dart';

class CosmicScoreRepositoryImpl implements CosmicScoreRepository {
  @override
  Future<CosmicEnergyScore> getTodayScore() async {
    final now = DateTime.now();
    final day = now.day + now.month * 31 + now.year % 100;
    final score = 60 + (day % 35);
    return CosmicEnergyScore(
      totalScore: score.clamp(0, 100),
      date: now,
    );
  }

  @override
  Future<int?> getUnlockedSubScore(String category) async => null;
}
