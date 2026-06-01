import 'package:decimal/decimal.dart';

class FeeCalculation {
  final Decimal exchangeRate;
  final Decimal transferFee;
  final Decimal weekendSurcharge;
  final Decimal totalPayable;
  final Decimal recipientGets;

  FeeCalculation({
    required this.exchangeRate,
    required this.transferFee,
    required this.weekendSurcharge,
    required this.totalPayable,
    required this.recipientGets,
  });
}
