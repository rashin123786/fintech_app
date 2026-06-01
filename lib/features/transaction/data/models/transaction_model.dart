import 'package:hive/hive.dart';
part 'transaction_model.g.dart';

@HiveType(typeId: 0)
class TransactionModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  double amount;

  @HiveField(2)
  String currency;

  @HiveField(3)
  String status;

  @HiveField(4)
  String beneficiaryName;

  @HiveField(5)
  DateTime createdAt;

  @HiveField(6)
  String accountNumber;

  TransactionModel({
    required this.id,
    required this.amount,
    required this.currency,
    required this.status,
    required this.beneficiaryName,
    required this.accountNumber,
    required this.createdAt,
  });
}
