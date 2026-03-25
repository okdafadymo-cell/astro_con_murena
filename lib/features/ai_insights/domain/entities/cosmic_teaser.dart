import 'package:equatable/equatable.dart';

/// Single AI teaser — 2–3 lines max; never a full reading.
class CosmicTeaser extends Equatable {
  const CosmicTeaser({
    required this.text,
    required this.generatedAt,
    this.category,
  });

  final String text;
  final DateTime generatedAt;
  final String? category;

  @override
  List<Object?> get props => [text, generatedAt, category];
}
