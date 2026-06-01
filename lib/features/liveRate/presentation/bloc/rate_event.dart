part of 'rate_bloc.dart';

abstract class RateEvent {}

class StartRateStream extends RateEvent {}

class _RatesUpdated extends RateEvent {
  final RateEntity rateEntity;

  _RatesUpdated(this.rateEntity);
}

class RefreshRates extends RateEvent {
  final int seconds;
  RefreshRates(this.seconds);
}

class SelectCurrencyEvent extends RateEvent {
  final String currency;

  SelectCurrencyEvent(this.currency);
}

class StopRateStream extends RateEvent {}
