import 'dart:math';

import 'package:decimal/decimal.dart';
import 'package:fintech_app/features/exchange/presentation/widgets/fee_breakdown_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:slider_button/slider_button.dart';

import '../../../beneficiary/domain/entities/beneficiary_entity.dart';
import '../../../beneficiary/presentation/bloc/beneficiary_bloc.dart';
import '../../../transaction/domain/entities/transaction_entity.dart';
import '../../../transaction/presentation/bloc/transaction_bloc.dart';

class ReviewTransferBottomSheet extends StatelessWidget {
  ReviewTransferBottomSheet({
    super.key,
    required this.currency,
    required this.totalPayable,
  });
  final String currency;
  final Decimal totalPayable;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20,
        children: [
          Text(
            "Review Transfer",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const FeeBreakdownCard(isExchangeScreen: false),
          BlocBuilder<BeneficiaryBloc, BeneficiaryState>(
            builder: (context, state) {
              if (state is BeneficiaryLoaded) {
                if (state.beneficiaries.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        context.push('/addBeneficiary');
                      },
                      child: const Text(
                        "Add Beneficiary",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }

                return Form(
                  key: _formKey,
                  child: DropdownButtonFormField<Beneficiary>(
                    decoration: InputDecoration(
                      labelText: "Select Beneficiary",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: state.beneficiaries.map((beneficiary) {
                      return DropdownMenuItem(
                        value: beneficiary,
                        child: Text(
                          "${beneficiary.nickname} • ${beneficiary.bankName}",
                        ),
                      );
                    }).toList(),
                    validator: (value) {
                      if (value == null || state.beneficiaries.isEmpty) {
                        return "Please select a beneficiary";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      if (value != null) {
                        context.read<BeneficiaryBloc>().add(
                          SelectBeneficiaryEvent(value),
                        );
                      }
                    },
                  ),
                );
              }

              return const SizedBox();
            },
          ),
          // StatusChipWidget(),
          Center(
            child: BlocListener<TransactionBloc, TransactionState>(
              listener: (context, state) {
                if (state is TransactionAddedRandomStatus) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Transaction added with status: ${state.transaction.status}",
                      ),
                    ),
                  );
                }
                context.pop();
              },
              child: SliderButton(
                action: () async {
                  final beneficiaryState = context
                      .read<BeneficiaryBloc>()
                      .state;
                  if (beneficiaryState is! BeneficiaryLoaded ||
                      beneficiaryState.beneficiaries.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please add a beneficiary first"),
                      ),
                    );
                    context.pop();
                    return false;
                  }

                  if (!(_formKey.currentState?.validate() ?? false)) {
                    return false;
                  }

                  if (beneficiaryState.selectedBeneficiary != null) {
                    final randomStatus = TransactionStatus
                        .values[Random().nextInt(
                          TransactionStatus.values.length,
                        )]
                        .name;

                    context.read<TransactionBloc>().add(
                      AddTransactionEvent(
                        TransactionEntity(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          amount: totalPayable.toDouble(),
                          currency: currency,
                          status: randomStatus,
                          accountNumber:
                              beneficiaryState.selectedBeneficiary != null
                              ? beneficiaryState
                                    .selectedBeneficiary!
                                    .accountNumber
                                    .toString()
                              : "0",
                          beneficiaryName:
                              beneficiaryState.selectedBeneficiary != null
                              ? beneficiaryState.selectedBeneficiary!.nickname
                              : "Unknown",
                          createdAt: DateTime.now(),
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select a beneficiary"),
                      ),
                    );
                    return false;
                  }

                  return true;
                },

                label: Text(
                  "Pay Now",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                icon: Center(child: Icon(Icons.attach_money)),

                ///Change All the color and size from here.
                width: MediaQuery.of(context).size.width * 0.8,

                // radius: 10,
                alignLabel: Alignment.center,
                buttonColor: Colors.lightGreen,
                backgroundColor: const Color.fromARGB(255, 236, 255, 214),

                baseColor: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
