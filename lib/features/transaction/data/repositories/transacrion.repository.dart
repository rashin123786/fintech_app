import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repo.dart';
import '../datasources/transaction_datasource.dart';
import '../models/transaction_model.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDataSource localDataSource;

  TransactionRepositoryImpl(this.localDataSource);

  @override
  Future<void> saveTransaction(TransactionEntity transaction) async {
    await localDataSource.saveTransaction(
      TransactionModel(
        id: transaction.id,
        amount: transaction.amount,
        beneficiaryName: transaction.beneficiaryName,
        currency: transaction.currency,
        accountNumber: transaction.accountNumber,
        createdAt: transaction.createdAt,
        status: transaction.status,
      ),
    );
  }

  @override
  Future<List<TransactionEntity>> getTransactions() async {
    final result = await localDataSource.getTransactions();

    return result.map((e) {
      return TransactionEntity(
        id: e.id,
        amount: e.amount,
        currency: e.currency,
        beneficiaryName: e.beneficiaryName,
        accountNumber: e.accountNumber,
        createdAt: e.createdAt,
        status: TransactionStatus.values
            .firstWhere(
              (status) => status.toString().split('.').last == e.status,
              orElse: () => TransactionStatus.pending,
            )
            .toString()
            .split('.')
            .last,
      );
    }).toList();
  }
}
