
abstract class ExchangeRepository {
  // Future<ExchangeRateEntity> getExchangeRates({required String from});
  Future<double> convertCurrency({required String from, required String to});
  Future<List<Map<String, dynamic>>> getAvailableCurrencies();
}
