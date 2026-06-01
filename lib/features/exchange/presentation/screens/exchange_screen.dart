import 'package:fintech_app/features/exchange/presentation/widgets/header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/exchange/exchange_bloc.dart';
import '../widgets/bottom_sheet.dart';
import '../widgets/drawer.dart';
import '../widgets/send_amount.dart';
import '../widgets/fee_breakdown_card.dart';
import '../widgets/receipient_widget.dart';
import '../widgets/swap_button.dart';

class ExchangeScreen extends StatefulWidget {
  const ExchangeScreen({super.key});

  @override
  State<ExchangeScreen> createState() => _ExchangeScreenState();
}

class _ExchangeScreenState extends State<ExchangeScreen> {
  final TextEditingController amountController = TextEditingController();
  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const DrawerWidget(),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExchangeHeader(),
              const SizedBox(height: 24),

              // const RateCard(),
              const SizedBox(height: 24),

              const Text(
                'YOU SEND',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 10),

              SendAmountField(amountController: amountController),
              const SizedBox(height: 16),

              const SwapCurrenciesButton(),

              const SizedBox(height: 16),

              const Text(
                'RECIPIENT GETS',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 10),

              const ReceiveAmountField(),

              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  final exchangeState = context.read<ExchangeBloc>().state;

                  if (exchangeState is AvailableCurrenciesLoaded &&
                      exchangeState.feeCalculation != null) {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) {
                        return ReviewTransferBottomSheet(
                          currency: exchangeState.selectedSendCurrency,
                          totalPayable:
                              exchangeState.feeCalculation!.totalPayable,
                        );
                      },
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter a valid amount"),
                      ),
                    );
                  }
                },
                child: Text("Review Transfer"),
              ),

              const FeeBreakdownCard(isExchangeScreen: true),
            ],
          ),
        ),
      ),
    );
  }
}
