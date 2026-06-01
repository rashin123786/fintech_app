import 'package:fintech_app/features/liveRate/presentation/bloc/rate_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/header_widget.dart';
import '../widgets/rate_card_widget.dart';
import '../widgets/rate_chart_widget.dart';

class RateScreen extends StatefulWidget {
  const RateScreen({super.key});

  @override
  State<RateScreen> createState() => _RateScreenState();
}

class _RateScreenState extends State<RateScreen> {
  @override
  void initState() {
    super.initState();

    context.read<RateBloc>().add(StartRateStream());
  }

  @override
  void dispose() {
    context.read<RateBloc>().add(StopRateStream());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<RateBloc, RateState>(
          builder: (context, state) {
            if (state is RateLoaded) {
              final rates = state.rates.rates;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Header(),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: 130,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: rates.entries
                            .take(10)
                            .map(
                              (e) => GestureDetector(
                                onTap: () {
                                  context.read<RateBloc>().add(
                                    SelectCurrencyEvent(e.key),
                                  );
                                },
                                child: RateCard(
                                  currency: e.key,
                                  rate: e.value,
                                  isSelected: e.key == state.selectedCurrency,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),

                    const SizedBox(height: 20),
                    LinearProgressIndicator(
                      value: state.refreshCount / 30,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    const SizedBox(height: 8),

                    Text("Refresh in ${state.refreshCount} sec"),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.4,
                      child: RateChart(
                        history: state.chartHistory,
                        pairName: "USD/${state.selectedCurrency}",
                      ),
                    ),
                    const SizedBox(height: 30),

                    // AlertHeader(),
                    const SizedBox(height: 20),
                  ],
                ),
              );
            }

            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
