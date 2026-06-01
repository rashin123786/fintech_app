import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../exchange/presentation/widgets/shimmer.dart';
import '../bloc/beneficiary_bloc.dart';
import '../widgets/beneficiary_card.dart';

class BeneficiaryScreen extends StatefulWidget {
  const BeneficiaryScreen({super.key});

  @override
  State<BeneficiaryScreen> createState() => _BeneficiaryScreenState();
}

class _BeneficiaryScreenState extends State<BeneficiaryScreen> {
  @override
  void initState() {
    super.initState();

    context.read<BeneficiaryBloc>().add(LoadBeneficiaries());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Row(
                children: [
                  const Text(
                    "Beneficiaries",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const Spacer(),

                  IconButton(
                    onPressed: () {
                      context.push('/addBeneficiary');
                    },
                    icon: const Icon(Icons.person_add_alt_1),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: BlocBuilder<BeneficiaryBloc, BeneficiaryState>(
                  buildWhen: (previous, current) {
                    return current is! BeneficiaryActionState;
                  },
                  builder: (context, state) {
                    if (state is BeneficiaryLoading) {
                      return ListView.builder(
                        itemCount: 5,
                        itemBuilder: (context, index) => const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.0),
                          child: ShimmerWidget(),
                        ),
                      );
                    }

                    if (state is BeneficiaryLoaded) {
                      if (state.beneficiaries.isEmpty) {
                        return const Center(
                          child: Text("No Beneficiaries Found"),
                        );
                      }

                      return ListView.builder(
                        itemCount: state.beneficiaries.length,
                        itemBuilder: (context, index) {
                          final beneficiary = state.beneficiaries[index];

                          return BeneficiaryCard(beneficiary: beneficiary);
                        },
                      );
                    }

                    if (state is BeneficiaryScreenError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }

                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
