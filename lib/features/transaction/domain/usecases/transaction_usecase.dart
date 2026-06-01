import '../entities/transaction_entity.dart';
import '../repositories/transaction_repo.dart';

class TransactionsUseCase {
  final TransactionRepository repository;

  TransactionsUseCase(this.repository);
  Future<List<TransactionEntity>> getTransactions() {
    return repository.getTransactions();
  }

  Future<void> saveTransaction(TransactionEntity transaction) {
    return repository.saveTransaction(transaction);
  }

  // List<TransactionEntity> filterTransactions({
  //   required List<TransactionEntity> transactions,
  //   required TransactionFilter filter,
  // }) {
  //   return transactions.where((tx) {
  //     if (filter.minAmount != null && tx.amount < filter.minAmount!) {
  //       return false;
  //     }

  //     if (filter.maxAmount != null && tx.amount > filter.maxAmount!) {
  //       return false;
  //     }

  //     if (filter.currency != null &&
  //         filter.currency!.isNotEmpty &&
  //         tx.currency != filter.currency) {
  //       return false;
  //     }

  //     if (filter.status != null &&
  //         filter.status!.isNotEmpty &&
  //         tx.status != filter.status) {
  //       return false;
  //     }

  //     if (filter.search != null &&
  //         filter.search!.isNotEmpty &&
  //         !tx.beneficiaryName.toLowerCase().contains(
  //           filter.search!.toLowerCase(),
  //         )) {
  //       return false;
  //     }

  //     return true;
  //   }).toList();
  // }
}
