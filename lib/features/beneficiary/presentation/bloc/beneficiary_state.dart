part of 'beneficiary_bloc.dart';

abstract class BeneficiaryState {}

class BeneficiaryInitial extends BeneficiaryState {}

class BeneficiaryLoading extends BeneficiaryState {}

class BeneficiaryLoaded extends BeneficiaryState {
  final List<Beneficiary> beneficiaries;
  final Beneficiary? selectedBeneficiary;

  BeneficiaryLoaded(this.beneficiaries, {this.selectedBeneficiary});

  BeneficiaryLoaded copyWith({
    List<Beneficiary>? beneficiaries,
    Beneficiary? selectedBeneficiary,
  }) {
    return BeneficiaryLoaded(
      beneficiaries ?? this.beneficiaries,
      selectedBeneficiary: selectedBeneficiary ?? this.selectedBeneficiary,
    );
  }
}

class BeneficiaryError extends BeneficiaryState {
  final String message;

  BeneficiaryError(this.message);
}

class BeneficiaryScreenError extends BeneficiaryState {
  final String message;

  BeneficiaryScreenError(this.message);
}

class BeneficiaryActionState extends BeneficiaryState {
  final String message;

  BeneficiaryActionState(this.message);
}
