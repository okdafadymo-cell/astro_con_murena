import '../../../../core/api/claude_api_client.dart';
import '../../domain/entities/cosmic_teaser.dart';

/// Remote data source for cosmic teasers via Claude API.
class ClaudeTeaserRemote {
  ClaudeTeaserRemote(this._client);

  final ClaudeApiClient _client;

  Future<CosmicTeaser> getTeaser({
    String? chartContext,
    String? birthDate,
    String? birthTime,
    String? birthCity,
    String? category,
  }) async {
    final String userMessage;
    if (chartContext != null && chartContext.isNotEmpty) {
      userMessage = chartContext;
    } else {
      final context = [
        if (birthDate != null) 'Birth date: $birthDate',
        if (birthTime != null) 'Birth time: $birthTime',
        if (birthCity != null) 'Birth city: $birthCity',
      ].join(', ');
      userMessage = category != null
          ? 'Give a very short mysterious teaser about $category for today. 2-3 sentences only.'
          : context.isNotEmpty
              ? 'Give a very short mysterious cosmic teaser for today. 2-3 sentences only. User context: $context'
              : 'Give a very short mysterious cosmic teaser for today. 2-3 sentences only.';
    }
    final text = await _client.getTeaser(userMessage: userMessage);
    return CosmicTeaser(
      text: text,
      generatedAt: DateTime.now(),
      category: category,
    );
  }
}
