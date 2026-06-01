import '../../features/transaction/domain/entities/transaction_entity.dart';

Map<String, List<TransactionEntity>> groupTransactionsByDate(
  List<TransactionEntity> transactions,
) {
  final Map<String, List<TransactionEntity>> grouped = {};

  final now = DateTime.now();

  for (final tx in transactions) {
    String key;

    final difference = now.difference(tx.createdAt).inDays;

    if (difference == 0) {
      key = "Today";
    } else if (difference == 1) {
      key = "Yesterday";
    } else {
      key = "${tx.createdAt.day}/${tx.createdAt.month}/${tx.createdAt.year}";
    }

    grouped.putIfAbsent(key, () => []);

    grouped[key]!.add(tx);
  }

  return grouped;
}
