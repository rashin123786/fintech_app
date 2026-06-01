import 'package:hive/hive.dart';

import '../../features/transaction/data/models/transaction_model.dart';

class HiveService {
  static const transactionBox = "transactions";

  Future<Box<TransactionModel>> openTransactionBox() async {
    return await Hive.openBox<TransactionModel>(transactionBox);
  }
}
