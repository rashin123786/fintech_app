import '../../domain/repositories/exchange_repository.dart';
import '../datasources/exchange_remote_datasource.dart';

class ExchangeRepositoryImpl implements ExchangeRepository {
  final ExchangeRemoteDataSource remoteDataSource;

  ExchangeRepositoryImpl(this.remoteDataSource);

  // @override
  // Future<ExchangeRateEntity> getExchangeRates({required String from}) {
  //   return remoteDataSource.getExchangeRates(from: from);
  // }

  @override
  Future<double> convertCurrency({
    required String from,
    required String to,
  }) async {
    return await remoteDataSource.convertCurrency(from: from, to: to);
  }

  @override
  Future<List<Map<String, dynamic>>> getAvailableCurrencies() async {
    return await remoteDataSource.getAvailableCurrencies();
  }
}
