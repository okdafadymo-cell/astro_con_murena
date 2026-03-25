import 'package:equatable/equatable.dart';

/// Daily composite cosmic energy score 0–100.
class CosmicEnergyScore extends Equatable {
  const CosmicEnergyScore({
    required this.totalScore,
    required this.date,
    this.loveScore,
    this.careerScore,
    this.moneyScore,
  });

  final int totalScore;
  final DateTime date;
  final int? loveScore;
  final int? careerScore;
  final int? moneyScore;

  @override
  List<Object?> get props => [totalScore, date, loveScore, careerScore, moneyScore];
}
