// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fintech_app/features/transaction/domain/usecases/transaction_usecase.dart';
import 'package:fintech_app/features/transaction/presentation/bloc/transaction_filter.dart';

import '../../domain/entities/transaction_entity.dart';

part 'transaction_event.dart';
part 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionsUseCase transactionUseCase;
  List<TransactionEntity> _allTransactions = [];
  List<TransactionEntity> _filteredTransactions = [];
  TransactionBloc(this.transactionUseCase) : super(TransactionInitial()) {
    on<AddTransactionEvent>(_onAddTransaction);
    on<LoadTransactionsEvent>(_onLoadTransactions);
    on<FilterTransactionsEvent>(_onFilterTransactions);
  }

  Future<void> _onAddTransaction(
    AddTransactionEvent event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await transactionUseCase.saveTransaction(event.transaction);
      emit(TransactionAddedRandomStatus(event.transaction));
      _allTransactions = await transactionUseCase.getTransactions();

      _filteredTransactions = List.from(_allTransactions);

      emit(TransactionLoaded(_filteredTransactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onFilterTransactions(
    FilterTransactionsEvent event,
    Emitter<TransactionState> emit,
  ) async {
    final filter = event.filter;

    _filteredTransactions = _allTransactions.where((tx) {
      final amountMatch =
          (filter.minAmount == null || tx.amount >= filter.minAmount!) &&
          (filter.maxAmount == null || tx.amount <= filter.maxAmount!);

      final currencyMatch =
          filter.currency == null || tx.currency == filter.currency;

      final statusMatch =
          filter.status == null ||
          filter.status!.isEmpty ||
          tx.status == filter.status;
      final searchMatch =
          filter.searchText == null ||
          tx.beneficiaryName.toLowerCase().contains(
            filter.searchText!.toLowerCase(),
          );

      return amountMatch && currencyMatch && statusMatch && searchMatch;
    }).toList();

    emit(TransactionLoaded(_filteredTransactions));
  }

  Future<void> _onLoadTransactions(
    LoadTransactionsEvent event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoading());

    try {
      _allTransactions = await transactionUseCase.getTransactions();

      _filteredTransactions = List.from(_allTransactions);

      emit(TransactionLoaded(_filteredTransactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }
}
