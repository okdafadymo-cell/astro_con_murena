import '../../domain/entities/compatibility_result.dart';
import '../../domain/repositories/compatibility_repository.dart';

class CompatibilityRepositoryImpl implements CompatibilityRepository {
  @override
  Future<CompatibilityResult> getCompatibility({
    required DateTime userBirthDate,
    required DateTime otherBirthDate,
  }) async {
    final a = userBirthDate.day + userBirthDate.month * 31;
    final b = otherBirthDate.day + otherBirthDate.month * 31;
    final score = (70 + ((a - b).abs() % 30)).clamp(0, 100);
    return CompatibilityResult(score: score, otherBirthDate: otherBirthDate);
  }

  @override
  Future<String?> getFullExplanation({
    required DateTime userBirthDate,
    required DateTime otherBirthDate,
  }) async => null;
}
