import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/exchange/exchange_bloc.dart';

class FeeBreakdownCard extends StatelessWidget {
  const FeeBreakdownCard({super.key, required this.isExchangeScreen});
  final bool isExchangeScreen;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExchangeBloc, ExchangeState>(
      builder: (context, state) {
        if (state is AvailableCurrenciesLoaded &&
            state.feeCalculation != null) {
          final fee = state.feeCalculation!;

          return Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                Visibility(
                  visible: !isExchangeScreen,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Fee Breakdown",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                _FeeRow(
                  title:
                      'Exchange rate\n(1 ${state.selectedSendCurrency} to ${state.selectedReceiveCurrency})',
                  value:
                      "${Decimal.parse(fee.exchangeRate.toStringAsFixed(4))}",
                ),

                _FeeRow(
                  title: 'Transfer fee\nin ${state.selectedSendCurrency}',
                  value: "${Decimal.parse(fee.transferFee.toStringAsFixed(2))}",
                ),

                _FeeRow(
                  title: 'Weekend surcharge\nin ${state.selectedSendCurrency}',
                  value:
                      "${Decimal.parse(fee.weekendSurcharge.toStringAsFixed(2))}",
                ),

                _FeeRow(
                  title: 'Total payable\nin ${state.selectedSendCurrency}',
                  value:
                      "${Decimal.parse(fee.totalPayable.toStringAsFixed(2))}",
                  isBold: true,
                ),
              ],
            ),
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}

class _FeeRow extends StatelessWidget {
  final String title;
  final String value;
  final bool isBold;

  const _FeeRow({
    required this.title,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: isBold ? Colors.blue : null,
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
