part of 'exchange_bloc.dart';

abstract class ExchangeEvent {}

class GetAvailableCurrenciesEvent extends ExchangeEvent {}

class ChangeSendCurrencyEvent extends ExchangeEvent {
  final String currency;

  ChangeSendCurrencyEvent(this.currency);
}

class ConvertCurrencyEvent extends ExchangeEvent {
  final String from;
  final String to;
  final double amount;

  ConvertCurrencyEvent({
    required this.from,
    required this.to,
    required this.amount,
  });
}

class ChangeReceiveCurrencyEvent extends ExchangeEvent {
  final String currency;

  ChangeReceiveCurrencyEvent(this.currency);
}

class SwapCurrenciesEvent extends ExchangeEvent {
  final String newFrom;
  final String newTo;
  final double amount;

  SwapCurrenciesEvent({
    required this.newFrom,
    required this.newTo,
    required this.amount,
  });

  List<Object?> get props => [newFrom, newTo, amount];
}

class OpenReceiveCurrencySearchEvent extends ExchangeEvent {
  OpenReceiveCurrencySearchEvent();
}

class ClearCurrencySearchFlagEvent extends ExchangeEvent {
  ClearCurrencySearchFlagEvent();
}
