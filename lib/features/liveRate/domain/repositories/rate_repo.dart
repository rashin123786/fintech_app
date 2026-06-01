import '../entities/rate_entity.dart';

abstract class RateRepository {
  Future<RateEntity> getLiveRates();
  Future<List<double>> getHistoryRates(String currency);
}
