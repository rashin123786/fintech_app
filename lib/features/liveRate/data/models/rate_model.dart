import '../../domain/entities/rate_entity.dart';

class RateModel extends RateEntity {
  const RateModel({
    required super.base,
    required super.date,
    required super.rates,
  });

  factory RateModel.fromJson(Map<String, dynamic> json) {
    return RateModel(
      base: json['base'],
      date: json['date'],
      rates: Map<String, double>.from(
        json['rates'].map(
          (key, value) => MapEntry(key, (value as num).toDouble()),
        ),
      ),
    );
  }
}
