import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/exchange/exchange_bloc.dart';

class SwapCurrenciesButton extends StatelessWidget {
  const SwapCurrenciesButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExchangeBloc, ExchangeState>(
      builder: (context, state) {
        if (state is! AvailableCurrenciesLoaded) return const SizedBox();

        return Center(
          child: GestureDetector(
            onTap: () => context.read<ExchangeBloc>().add(
              SwapCurrenciesEvent(
                newFrom: state.selectedReceiveCurrency,
                newTo: state.selectedSendCurrency,
                amount: state.amount,
              ),
            ),
            // key changes every swap → TweenAnimationBuilder reruns from 0
            child: TweenAnimationBuilder<double>(
              key: ValueKey(state.selectedSendCurrency),
              tween: Tween(begin: 0.0, end: 3.14159),
              duration: const Duration(milliseconds: 350),
              builder: (_, angle, child) =>
                  Transform.rotate(angle: angle, child: child),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(),
                ),
                child: const Icon(Icons.swap_vert_rounded, size: 20),
              ),
            ),
          ),
        );
      },
    );
  }
}
