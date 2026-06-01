import '../../domain/entities/rate_entity.dart';
import '../../domain/repositories/rate_repo.dart';
import '../datasources/rate_datasource.dart';

class RateRepoImpl implements RateRepository {
  final RateDataSource rateDataSource;

  RateRepoImpl(this.rateDataSource);

  @override
  Future<RateEntity> getLiveRates() async {
    final rateModel = await rateDataSource.getLiveRate();
    return RateEntity(
      base: rateModel.base,
      date: rateModel.date,
      rates: rateModel.rates,
    );
  }

  @override
  Future<List<double>> getHistoryRates(String currency) async {
    return await rateDataSource.getHistoryRates(currency);
  }
}
