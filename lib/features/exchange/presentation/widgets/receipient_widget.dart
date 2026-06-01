import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/exchange/exchange_bloc.dart';
import '../screens/currency_search_screen.dart';

class ReceiveAmountField extends StatelessWidget {
  const ReceiveAmountField({super.key});

  Future<void> _openSearch(
    BuildContext context,
    AvailableCurrenciesLoaded state,
  ) async {
    final picked = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => CurrencySearchScreen(
          currencies: state.currencies,
          selectedCode: state.selectedReceiveCurrency,
        ),
      ),
    );

    if (picked == null || !context.mounted) return;
    if (picked == state.selectedSendCurrency) return;

    context.read<ExchangeBloc>().add(ChangeReceiveCurrencyEvent(picked));
    context.read<ExchangeBloc>().add(
      ConvertCurrencyEvent(
        from: state.selectedSendCurrency,
        to: picked,
        amount: state.amount,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExchangeBloc, ExchangeState>(
      builder: (context, state) {
        if (state is AvailableCurrenciesLoaded) {
          final info = state.currencies.firstWhere(
            (c) => c['code'] == state.selectedReceiveCurrency,
            orElse: () => {'code': state.selectedReceiveCurrency, 'flag': ''},
          );

          return Container(
            height: 95,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => _openSearch(context, state),
                  child: SizedBox(
                    width: 110,
                    child: Row(
                      children: [
                        Text(
                          info['flag'] as String? ?? '',
                          style: const TextStyle(fontSize: 20),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            state.selectedReceiveCurrency,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.keyboard_arrow_down, size: 20),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      state.convertedAmount.toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}
