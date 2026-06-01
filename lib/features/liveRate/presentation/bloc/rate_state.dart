part of 'rate_bloc.dart';

abstract class RateState {}

class RateInitial extends RateState {}

class RateLoading extends RateState {}

class RateLoaded extends RateState {
  final RateEntity rates;
  final int refreshCount;
  final String selectedCurrency;

  final List<double> chartHistory;

  RateLoaded({
    required this.rates,
    required this.refreshCount,
    required this.selectedCurrency,
    required this.chartHistory,
  });
  RateLoaded copyWith({
    RateEntity? rates,
    int? refreshCount,
    String? selectedCurrency,
    List<double>? chartHistory,
  }) {
    return RateLoaded(
      rates: rates ?? this.rates,
      refreshCount: refreshCount ?? this.refreshCount,
      selectedCurrency: selectedCurrency ?? this.selectedCurrency,
      chartHistory: chartHistory ?? this.chartHistory,
    );
  }
}
