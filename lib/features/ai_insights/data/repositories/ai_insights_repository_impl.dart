import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/api/claude_api_client.dart';
import '../../../../core/services/birth_chart_service.dart';
import '../../domain/entities/cosmic_teaser.dart';
import '../../domain/entities/locked_insight.dart';
import '../../domain/repositories/ai_insights_repository.dart';
import '../datasources/claude_teaser_remote.dart';

class AiInsightsRepositoryImpl implements AiInsightsRepository {
  AiInsightsRepositoryImpl({
    required ClaudeApiClient apiClient,
    BirthChartService? birthChartService,
    FirebaseFirestore? firestore,
  })  : _remote = ClaudeTeaserRemote(apiClient),
        _birthChart = birthChartService,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final ClaudeTeaserRemote _remote;
  final BirthChartService? _birthChart;
  final FirebaseFirestore _firestore;

  @override
  Future<CosmicTeaser> getTeaser({
    String? userId,
    String? birthDate,
    String? birthTime,
    String? birthCity,
    String? category,
  }) async {
    String? chartContext;
    DateTime? dateForChart;
    String? timeOfBirth = birthTime;
    String? cityOfBirth = birthCity;

    if (userId != null && _birthChart != null) {
      try {
        final doc = await _firestore.collection('users').doc(userId).get();
        final data = doc.data();
        if (data != null) {
          timeOfBirth ??= data['timeOfBirth'] as String?;
          cityOfBirth ??= data['cityOfBirth'] as String?;
          final bd = data['birthDate'];
          if (bd is Timestamp) {
            dateForChart = bd.toDate();
          } else if (bd is String && bd.isNotEmpty) {
            dateForChart = DateTime.tryParse(bd);
          }
          if (birthDate != null) dateForChart ??= DateTime.tryParse(birthDate);
        }
        chartContext = await _birthChart.getChartContextForUser(
          userId: userId,
          birthDate: dateForChart,
          timeOfBirth: timeOfBirth,
          cityOfBirth: cityOfBirth,
        );
      } catch (_) {
        chartContext = null;
      }
    }

    return _remote.getTeaser(
      chartContext: chartContext,
      birthDate: birthDate,
      birthTime: timeOfBirth,
      birthCity: cityOfBirth,
      category: category,
    );
  }

  @override
  Future<List<LockedInsight>> getLockedInsights() async {
    return LockedInsightCategory.values
        .map((c) => LockedInsight(category: c))
        .toList();
  }

  @override
  Future<String?> getUnlockedInsightContent(LockedInsightCategory category) async {
    // Server-side: verify entitlement then call Claude for full content.
    // For now return null (premium gate).
    return null;
  }
}
