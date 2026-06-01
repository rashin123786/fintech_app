import 'dart:math';

import '../entities/rate_entity.dart';
import '../repositories/rate_repo.dart';

import 'dart:async';

class StreamRateUsecase {
  final RateRepository repository;

  StreamRateUsecase(this.repository);

  Stream<RateEntity> execute() async* {
    final random = Random();

    while (true) {
      final currentRate = await repository.getLiveRates();

      final updatedRates = <String, double>{};

      currentRate.rates.forEach((currency, rate) {
        final fluctuation = (random.nextDouble() - 0.5) * 0.01;

        updatedRates[currency] = rate * (1 + fluctuation);
      });

      yield RateEntity(
        base: currentRate.base,
        date: currentRate.date,
        rates: updatedRates,
      );

      await Future.delayed(const Duration(seconds: 30));
    }
  }
}

class HistoryRateUsecase {
  final RateRepository repository;

  HistoryRateUsecase(this.repository);

  Future<List<double>> execute(String currency) async {
    return await repository.getHistoryRates(currency);
  }
}
