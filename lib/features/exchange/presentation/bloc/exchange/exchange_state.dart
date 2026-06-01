part of 'exchange_bloc.dart';

abstract class ExchangeState {}

class ExchangeInitial extends ExchangeState {}

class ExchangeLoading extends ExchangeState {}

class AvailableCurrenciesLoaded extends ExchangeState {
  final List<Map<String, dynamic>> currencies;
  final String selectedSendCurrency;
  final String selectedReceiveCurrency;
  final double amount;
  final double convertedAmount;
  final double rate;
  final FeeCalculation? feeCalculation;

  AvailableCurrenciesLoaded({
    required this.currencies,
    required this.selectedSendCurrency,
    required this.selectedReceiveCurrency,
    this.amount = 0,
    this.convertedAmount = 0,
    this.rate = 0,
    this.feeCalculation,
  });

  AvailableCurrenciesLoaded copyWith({
    List<Map<String, dynamic>>? currencies,
    String? selectedSendCurrency,
    String? selectedReceiveCurrency,
    double? amount,
    double? convertedAmount,
    double? rate,
    FeeCalculation? feeCalculation,
  }) {
    return AvailableCurrenciesLoaded(
      currencies: currencies ?? this.currencies,
      selectedSendCurrency: selectedSendCurrency ?? this.selectedSendCurrency,
      selectedReceiveCurrency:
          selectedReceiveCurrency ?? this.selectedReceiveCurrency,
      amount: amount ?? this.amount,
      convertedAmount: convertedAmount ?? this.convertedAmount,
      rate: rate ?? this.rate,
      feeCalculation: feeCalculation ?? this.feeCalculation,
    );
  }
}
