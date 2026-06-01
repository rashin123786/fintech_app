enum TransactionStatus { pending, processing, completed, failed, refunded }

class TransactionEntity {
  final String id;
  final double amount;
  final String currency;
  final String status;
  final String beneficiaryName;
  final String accountNumber;
  final DateTime createdAt;

  TransactionEntity({
    required this.id,
    required this.amount,
    required this.currency,
    required this.status,
    required this.beneficiaryName,
    required this.accountNumber,
    required this.createdAt,
  });
}
