import 'package:equatable/equatable.dart';

/// Locked insight category — unlock via paywall.
enum LockedInsightCategory {
  love,
  career,
  financial,
  personalAdvice,
}

extension LockedInsightCategoryX on LockedInsightCategory {
  String get label {
    switch (this) {
      case LockedInsightCategory.love:
        return 'Love Insight';
      case LockedInsightCategory.career:
        return 'Career Insight';
      case LockedInsightCategory.financial:
        return 'Financial Energy';
      case LockedInsightCategory.personalAdvice:
        return 'Personal Advice';
    }
  }
}

/// Placeholder for a locked insight; content only after premium unlock.
class LockedInsight extends Equatable {
  const LockedInsight({
    required this.category,
    this.unlockedContent,
  });

  final LockedInsightCategory category;
  final String? unlockedContent;

  bool get isUnlocked => unlockedContent != null && unlockedContent!.isNotEmpty;

  @override
  List<Object?> get props => [category, unlockedContent];
}
