import '../entities/cosmic_energy_score.dart';

abstract class CosmicScoreRepository {
  Future<CosmicEnergyScore> getTodayScore();
  Future<int?> getUnlockedSubScore(String category);
}
