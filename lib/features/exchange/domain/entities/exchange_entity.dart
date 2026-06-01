class ExchangeRateEntity {
  final String base;
  final String date;
  final Map<String, double> rates;

  const ExchangeRateEntity({
    required this.base,
    required this.date,
    required this.rates,
  });
}
