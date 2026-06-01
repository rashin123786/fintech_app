import 'package:fintech_app/features/exchange/presentation/widgets/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/exchange/exchange_bloc.dart';

import '../screens/currency_search_screen.dart';

class SendAmountField extends StatelessWidget {
  final TextEditingController amountController;

  const SendAmountField({super.key, required this.amountController});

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
          selectedCode: state.selectedSendCurrency,
        ),
      ),
    );

    if (picked == null || !context.mounted) return;

    context.read<ExchangeBloc>().add(ChangeSendCurrencyEvent(picked));
    context.read<ExchangeBloc>().add(
      ConvertCurrencyEvent(
        from: picked,
        to: state.selectedReceiveCurrency,
        amount: double.tryParse(amountController.text) ?? 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExchangeBloc, ExchangeState>(
      builder: (context, state) {
        if (state is ExchangeLoading) {
          return const ShimmerWidget();
        }

        if (state is AvailableCurrenciesLoaded) {
          final info = state.currencies.firstWhere(
            (c) => c['code'] == state.selectedSendCurrency,
            orElse: () => {'code': state.selectedSendCurrency, 'flag': ''},
          );

          return Container(
            height: 95,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(),
            ),
            child: Row(
              children: [
                // ── Currency selector ─────────────────────────────────────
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
                            state.selectedSendCurrency,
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

                const SizedBox(width: 12),

                // ── Amount input (unchanged) ──────────────────────────────
                Expanded(
                  child: TextFormField(
                    controller: amountController,
                    textAlign: TextAlign.end,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "0.00",
                      hintStyle: TextStyle(),
                    ),
                    onChanged: (value) {
                      final amount = double.tryParse(value) ?? 0;
                      final currentState = context.read<ExchangeBloc>().state;
                      if (currentState is AvailableCurrenciesLoaded) {
                        context.read<ExchangeBloc>().add(
                          ConvertCurrencyEvent(
                            from: currentState.selectedSendCurrency,
                            to: currentState.selectedReceiveCurrency,
                            amount: amount,
                          ),
                        );
                      }
                    },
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
