import 'package:fintech_app/features/beneficiary/presentation/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/validators.dart';
import '../../domain/entities/beneficiary_entity.dart';
import '../bloc/beneficiary_bloc.dart';

class BeneficiaryForm extends StatefulWidget {
  const BeneficiaryForm({super.key});

  @override
  State<BeneficiaryForm> createState() => _BeneficiaryFormState();
}

class _BeneficiaryFormState extends State<BeneficiaryForm> {
  final _formKey = GlobalKey<FormState>();

  final nicknameController = TextEditingController();

  final bankController = TextEditingController();

  final countryController = TextEditingController();

  final accountController = TextEditingController();

  @override
  void dispose() {
    nicknameController.dispose();
    bankController.dispose();
    countryController.dispose();
    accountController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final beneficiary = Beneficiary(
      nickname: nicknameController.text.trim(),
      bankName: bankController.text.trim(),
      country: countryController.text.trim(),
      accountNumber: accountController.text.trim(),
      recentTransfer: false,
    );

    context.read<BeneficiaryBloc>().add(AddBeneficiaryEvent(beneficiary));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            CustomTextField(
              controller: nicknameController,
              label: "Nickname",
              validator: Validators.validateNickname,
            ),

            const SizedBox(height: 16),

            CustomTextField(
              controller: bankController,
              label: "Bank Name",
              validator: Validators.validateBank,
            ),

            const SizedBox(height: 16),

            CustomTextField(
              controller: countryController,
              label: "Country",
              validator: Validators.validateCountry,
            ),

            const SizedBox(height: 16),

            CustomTextField(
              controller: accountController,
              label: "Account Number",
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: Validators.validateAccount,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text("Add Beneficiary"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
