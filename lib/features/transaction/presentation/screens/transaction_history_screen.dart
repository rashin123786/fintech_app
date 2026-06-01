import 'package:fintech_app/features/transaction/presentation/widgets/status_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/date_group_helper.dart';
import '../../../../core/utils/mask_account.dart';
import '../bloc/transaction_bloc.dart';
import '../bloc/transaction_filter.dart';
import '../widgets/range_slider.dart';

class TransactionHistotyScreen extends StatefulWidget {
  const TransactionHistotyScreen({super.key});

  @override
  State<TransactionHistotyScreen> createState() =>
      _TransactionHistotyScreenState();
}

class _TransactionHistotyScreenState extends State<TransactionHistotyScreen> {
  @override
  void initState() {
    context.read<TransactionBloc>().add(LoadTransactionsEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Transaction History")),
      body: Center(
        child: BlocBuilder<TransactionBloc, TransactionState>(
          builder: (context, state) {
            if (state is TransactionLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is TransactionLoaded) {
              final grouped = groupTransactionsByDate(state.transactions);

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    /// Search
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Search beneficiary",
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                      onChanged: (value) {
                        context.read<TransactionBloc>().add(
                          FilterTransactionsEvent(
                            TransactionFilter(searchText: value),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 16),

                    /// Filters Row
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const StatusDropdownWidget(),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// Amount Range
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Amount Range",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const RangeSliderWidget(),

                    const SizedBox(height: 20),

                    /// Transaction List
                    Expanded(
                      child: ListView(
                        children: grouped.entries.map((entry) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 12,
                                  bottom: 8,
                                ),
                                child: Text(
                                  entry.key,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              ...entry.value.map((tx) {
                                return Card(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  child: ListTile(
                                    isThreeLine: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),

                                    title: Text(
                                      tx.beneficiaryName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    subtitle: Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        maskAccount(
                                          tx.accountNumber.toString(),
                                        ),
                                      ),
                                    ),

                                    trailing: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          "${tx.amount.toStringAsFixed(2)} (${tx.currency})",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 6),
                                        StatusBadge(status: tx.status),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
