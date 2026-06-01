class TransactionFilter {
  final double? minAmount;
  final double? maxAmount;
  final String? currency;
  final String? status;
  final String? searchText;

  const TransactionFilter({
    this.minAmount,
    this.maxAmount,
    this.currency,
    this.status,
    this.searchText,
  });
}
