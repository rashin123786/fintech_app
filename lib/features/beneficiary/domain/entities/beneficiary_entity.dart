class Beneficiary {
  final String nickname;
  final String bankName;
  final String country;
  final String accountNumber;
  final bool recentTransfer;

  Beneficiary({
    required this.nickname,
    required this.bankName,
    required this.country,
    required this.accountNumber,
    this.recentTransfer = false,
  });
}
