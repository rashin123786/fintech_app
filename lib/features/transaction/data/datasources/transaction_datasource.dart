import '../../../../core/storage/hive_service.dart';
import '../models/transaction_model.dart';

abstract class TransactionLocalDataSource {
  Future<List<TransactionModel>> getTransactions();

  Future<void> saveTransaction(TransactionModel transaction);
}

class TransactionLocalDataSourceImpl implements TransactionLocalDataSource {
  final HiveService hiveService;

  TransactionLocalDataSourceImpl(this.hiveService);

  @override
  Future<List<TransactionModel>> getTransactions() async {
    final box = await hiveService.openTransactionBox();

    return box.values.toList();
  }

  @override
  Future<void> saveTransaction(TransactionModel transaction) async {
    final box = await hiveService.openTransactionBox();

    await box.add(transaction);
  }
}
