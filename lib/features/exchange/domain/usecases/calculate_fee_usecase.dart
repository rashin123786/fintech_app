import 'package:decimal/decimal.dart';
import '../entities/fee_entity.dart';

class FeeCalculatorUsecase {
  FeeCalculation calculate({
    required Decimal amount,
    required Decimal exchangeRate,
    required String sendCurrency,
    required String receiveCurrency,
  }) {
    Decimal feePercent;

    // Fee percentage rules
    if (sendCurrency == receiveCurrency) {
      feePercent = Decimal.zero;
    } else if (amount < Decimal.fromInt(100)) {
      feePercent = Decimal.parse('2.5');
    } else if (amount < Decimal.fromInt(1000)) {
      feePercent = Decimal.parse('1.5');
    } else {
      feePercent = Decimal.parse('0.8');
    }

    Decimal transferFee;

    if (sendCurrency == receiveCurrency) {
      transferFee = Decimal.fromInt(1);
    } else {
      transferFee = ((amount * feePercent) / Decimal.fromInt(100)).toDecimal();
    }

    // Weekend check
    final bool isWeekend =
        DateTime.now().weekday == DateTime.saturday ||
        DateTime.now().weekday == DateTime.sunday;

    // Weekend surcharge (FIXED)
    Decimal weekendSurcharge;

    if (isWeekend) {
      weekendSurcharge = amount * Decimal.parse('0.01');
    } else {
      weekendSurcharge = Decimal.zero;
    }

    // Total payable
    final Decimal totalPayable = amount + transferFee + weekendSurcharge;

    // Recipient gets
    final Decimal recipientGets = amount * exchangeRate;

    return FeeCalculation(
      exchangeRate: exchangeRate,
      transferFee: transferFee,
      weekendSurcharge: weekendSurcharge,
      totalPayable: totalPayable,
      recipientGets: recipientGets,
    );
  }
}
