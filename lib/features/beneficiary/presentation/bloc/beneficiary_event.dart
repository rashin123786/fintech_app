part of 'beneficiary_bloc.dart';

abstract class BeneficiaryEvent {}

class LoadBeneficiaries extends BeneficiaryEvent {}

class AddBeneficiaryEvent extends BeneficiaryEvent {
  final Beneficiary beneficiary;

  AddBeneficiaryEvent(this.beneficiary);
}

class SelectBeneficiaryEvent extends BeneficiaryEvent {
  final Beneficiary beneficiary;

  SelectBeneficiaryEvent(this.beneficiary);
}
