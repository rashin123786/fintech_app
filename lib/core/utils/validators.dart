class Validators {
  static String? validateNickname(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter nickname";
    }
    return null;
  }

  static String? validateBank(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter bank name";
    }
    return null;
  }

  static String? validateCountry(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter country";
    }
    return null;
  }

  static String? validateAccount(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter account number";
    }

    if (value.length < 8) {
      return "Invalid account number";
    }

    return null;
  }
}
