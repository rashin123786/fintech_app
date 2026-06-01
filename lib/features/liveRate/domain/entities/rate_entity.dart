class RateEntity {
  final String base;
  final String date;
  final Map<String, double> rates;

  const RateEntity({
    required this.base,
    required this.date,
    required this.rates,
  });
}
