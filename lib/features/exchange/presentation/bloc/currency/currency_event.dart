part of 'currency_bloc.dart';

abstract class CurrencySearchEvent extends Equatable {
  const CurrencySearchEvent();
  @override
  List<Object?> get props => [];
}

class CurrencySearchStarted extends CurrencySearchEvent {
  final List<Map<String, dynamic>> currencies;
  final String selectedCode;

  const CurrencySearchStarted({
    required this.currencies,
    required this.selectedCode,
  });

  @override
  List<Object?> get props => [currencies, selectedCode];
}

class CurrencySearchQueryChanged extends CurrencySearchEvent {
  final String query;

  const CurrencySearchQueryChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class CurrencySearchItemSelected extends CurrencySearchEvent {
  final String code;

  const CurrencySearchItemSelected(this.code);

  @override
  List<Object?> get props => [code];
}
