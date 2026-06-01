import 'package:fintech_app/core/network/dio_client.dart';

abstract class ExchangeRemoteDataSource {
  Future<double> convertCurrency({required String from, required String to});
  Future<List<Map<String, dynamic>>> getAvailableCurrencies();
}

class ExchangeRemoteDataSourceImpl implements ExchangeRemoteDataSource {
  final DioClient dioClient;

  ExchangeRemoteDataSourceImpl(this.dioClient);

  @override
  Future<double> convertCurrency({
    required String from,
    required String to,
  }) async {
    final response = await dioClient.get(
      '/latest',
      queryParameters: {'from': from, 'to': to},
    );

    return (response.data['rates'][to] as num).toDouble();
  }

  @override
  Future<List<Map<String, dynamic>>> getAvailableCurrencies() async {
    final response = await dioClient.get(
      'https://api.frankfurter.dev/v1/currencies',
    );

    final Map<String, dynamic> data = Map<String, dynamic>.from(response.data);

    return data.entries.map((entry) {
      return {'code': entry.key, 'name': entry.value};
    }).toList();
  }
}
