import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/beneficiary_bloc.dart';
import '../widgets/beneficiary_form.dart';

class AddBeneficiaryScreen extends StatelessWidget {
  const AddBeneficiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Beneficiary")),
      body: BlocListener<BeneficiaryBloc, BeneficiaryState>(
        listener: (context, state) {
          if (state is BeneficiaryActionState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }

          if (state is BeneficiaryLoaded) {
            Navigator.pop(context);
          }
        },
        child: const BeneficiaryForm(),
      ),
    );
  }
}
