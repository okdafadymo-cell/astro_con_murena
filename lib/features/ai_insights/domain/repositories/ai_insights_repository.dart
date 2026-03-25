import '../entities/cosmic_teaser.dart';
import '../entities/locked_insight.dart';

/// Repository for AI insights — teasers only; full content behind paywall.
abstract class AiInsightsRepository {
  /// Fetches a short cosmic teaser (2–3 lines). Never full interpretation.
  /// Pass [userId] to personalize with birth chart (Sun, Moon, Rising) when available.
  Future<CosmicTeaser> getTeaser({
    String? userId,
    String? birthDate,
    String? birthTime,
    String? birthCity,
    String? category,
  });

  /// Returns locked insight placeholders. Unlock via premium.
  Future<List<LockedInsight>> getLockedInsights();

  /// After premium unlock, fetch AI content for one category (server-side gate).
  Future<String?> getUnlockedInsightContent(LockedInsightCategory category);
}
