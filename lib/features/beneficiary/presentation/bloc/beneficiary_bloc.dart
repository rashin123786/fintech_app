// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';

import '../../domain/entities/beneficiary_entity.dart';
import '../../domain/usecases/beneficiary_usecases.dart';

part 'beneficiary_event.dart';
part 'beneficiary_state.dart';

class BeneficiaryBloc extends Bloc<BeneficiaryEvent, BeneficiaryState> {
  final BeneficiaryUseCase beneficiaryUseCase;
  BeneficiaryBloc(this.beneficiaryUseCase) : super(BeneficiaryInitial()) {
    on<AddBeneficiaryEvent>(_addBeneficiary);
    on<LoadBeneficiaries>(_loadBeneficiaries);
    on<SelectBeneficiaryEvent>(_selectBeneficiary);
  }
  Future<void> _addBeneficiary(
    AddBeneficiaryEvent event,
    Emitter<BeneficiaryState> emit,
  ) async {
    final duplicate = await beneficiaryUseCase.checkDuplicateUseCase(
      event.beneficiary.accountNumber,
    );

    if (duplicate) {
      emit(BeneficiaryActionState("Beneficiary already exists"));

      return;
    }

    await beneficiaryUseCase.addBeneficiary(event.beneficiary);

    add(LoadBeneficiaries());
  }

  Future<void> _selectBeneficiary(
    SelectBeneficiaryEvent event,
    Emitter<BeneficiaryState> emit,
  ) async {
    if (state is BeneficiaryLoaded) {
      final currentState = state as BeneficiaryLoaded;
      emit(currentState.copyWith(selectedBeneficiary: event.beneficiary));
    }
  }

  Future<void> _loadBeneficiaries(
    LoadBeneficiaries event,
    Emitter<BeneficiaryState> emit,
  ) async {
    emit(BeneficiaryLoading());

    final list = await beneficiaryUseCase.getBeneficiaries();

    emit(BeneficiaryLoaded(list));
  }
}
