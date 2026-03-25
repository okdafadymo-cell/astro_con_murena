import '../entities/compatibility_result.dart';

abstract class CompatibilityRepository {
  Future<CompatibilityResult> getCompatibility({
    required DateTime userBirthDate,
    required DateTime otherBirthDate,
  });
  Future<String?> getFullExplanation({
    required DateTime userBirthDate,
    required DateTime otherBirthDate,
  });
}
