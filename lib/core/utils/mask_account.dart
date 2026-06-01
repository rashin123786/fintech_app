String maskAccount(String accountNumber) {
  if (accountNumber.length <= 4) {
    return accountNumber;
  }

  return 'XXXXXX${accountNumber.substring(accountNumber.length - 4)}';
}
