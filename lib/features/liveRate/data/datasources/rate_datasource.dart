import 'dart:developer';

import 'package:intl/intl.dart';

import '../../../../core/network/dio_client.dart';
import '../models/rate_model.dart';

abstract class RateDataSource {
  Future<RateModel> getLiveRate();
  Future<List<double>> getHistoryRates(String currency);
}

class RateDataSourceImpl implements RateDataSource {
  final DioClient dioClient;

  RateDataSourceImpl(this.dioClient);
  @override
  Future<RateModel> getLiveRate() async {
    final response = await dioClient.get(
      'https://api.frankfurter.app/latest?from=USD',
    );
    log('Response: ${response.data}');
    return RateModel.fromJson(response.data);
  }

  @override
  Future<List<double>> getHistoryRates(String currency) async {
    final endDate = DateTime.now();

    final startDate = DateTime(endDate.year, endDate.month - 6, endDate.day);
    final response = await dioClient.get(
      'https://api.frankfurter.app/${DateFormat('yyyy-MM-dd').format(startDate)}..${DateFormat('yyyy-MM-dd').format(endDate)}?from=USD&to=$currency',
    );

    final rates = response.data['rates'] as Map<String, dynamic>;

    return rates.values.map((e) => (e[currency] as num).toDouble()).toList();
  }
}
