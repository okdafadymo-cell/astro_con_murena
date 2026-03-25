import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api/birth_chart_api_client.dart';
import '../../../core/api/claude_api_client.dart';
import '../../../core/services/birth_chart_service.dart';
import '../data/repositories/ai_insights_repository_impl.dart';
import 'cubit/ai_insights_cubit.dart';
import 'pages/ai_insights_page.dart';

/// Assembles AI insights feature with BLoC and repository.
/// [claudeApiKey] — Claude API key; empty uses fallback teasers only.
/// [rapidApiKey] — RapidAPI key for birth chart (Sun/Moon/Rising); empty skips chart personalization.
Widget buildAiInsightsFeature({
  String claudeApiKey = '',
  String rapidApiKey = '',
}) {
  final client = ClaudeApiClient(apiKey: claudeApiKey);
  final birthChartApi = BirthChartApiClient(rapidApiKey: rapidApiKey);
  final birthChartService = BirthChartService(apiClient: birthChartApi);
  final repository = AiInsightsRepositoryImpl(
    apiClient: client,
    birthChartService: birthChartService,
  );
  final cubit = AiInsightsCubit(repository);
  return BlocProvider<AiInsightsCubit>.value(
    value: cubit,
    child: const AiInsightsPage(),
  );
}
