import 'package:fintech_app/features/exchange/domain/repositories/exchange_repository.dart';

class GetExchangeRatesUseCase {
  final ExchangeRepository repository;

  GetExchangeRatesUseCase(this.repository);

  // Future<ExchangeRateEntity> call({required String from}) {
  //   return repository.getExchangeRates(from: from);
  // }

  Future<double> convertCurrencyUseCase({
    required String from,
    required String to,
  }) {
    return repository.convertCurrency(from: from, to: to);
  }

  Future<List<Map<String, dynamic>>> getAvailableCurrenciesUseCase() {
    return repository.getAvailableCurrencies();
  }
}
