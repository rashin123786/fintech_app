import '../entities/transaction_entity.dart';

abstract class TransactionRepository {
  Future<void> saveTransaction(TransactionEntity transaction);

  Future<List<TransactionEntity>> getTransactions();
}
