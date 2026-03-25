import 'package:equatable/equatable.dart';

class CompatibilityResult extends Equatable {
  const CompatibilityResult({
    required this.score,
    required this.otherBirthDate,
    this.fullExplanation,
  });

  final int score;
  final DateTime otherBirthDate;
  final String? fullExplanation;

  bool get isUnlocked => fullExplanation != null && fullExplanation!.isNotEmpty;

  @override
  List<Object?> get props => [score, otherBirthDate, fullExplanation];
}
