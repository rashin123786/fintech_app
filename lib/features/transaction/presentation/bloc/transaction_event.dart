part of 'transaction_bloc.dart';

abstract class TransactionEvent extends Equatable {
  const TransactionEvent();

  @override
  List<Object?> get props => [];
}

class AddTransactionEvent extends TransactionEvent {
  final TransactionEntity transaction;

  const AddTransactionEvent(this.transaction);

  @override
  List<Object?> get props => [transaction];
}

class LoadTransactionsEvent extends TransactionEvent {}

class FilterTransactionsEvent extends TransactionEvent {
  final TransactionFilter filter;

  const FilterTransactionsEvent(this.filter);

  @override
  List<Object?> get props => [filter];
}

class SelectTransactionStatusEvent extends TransactionEvent {
  final String status;

  const SelectTransactionStatusEvent(this.status);
}
