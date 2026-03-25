import 'package:equatable/equatable.dart';

class PremiumOfferings extends Equatable {
  const PremiumOfferings({
    this.monthlyPrice = '\$4.99',
    this.yearlyPrice = '\$29.99',
    this.singleReadingPrice = '\$2.99',
    this.yearlyBestValue = true,
  });

  final String monthlyPrice;
  final String yearlyPrice;
  final String singleReadingPrice;
  final bool yearlyBestValue;

  @override
  List<Object?> get props => [monthlyPrice, yearlyPrice, singleReadingPrice, yearlyBestValue];
}
