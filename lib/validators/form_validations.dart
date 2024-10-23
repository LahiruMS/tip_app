class FormValidators {
  static String? bankName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your bank name';
    }
    return null; // Field is valid
  }

  static String? accountNumber(String? value) {
    final RegExp accountNumberRegExp = RegExp(r'^\d{8,20}$');
    if (value == null || value.isEmpty) {
      return 'Please enter your account number';
    } else if (!accountNumberRegExp.hasMatch(value)) {
      return 'Please enter a valid account number (8-20 digits)';
    }
    return null;
  }

  static String? IBAN(String? value) {
    final RegExp ibanRegExp = RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{1,30}$');
    if (value == null || value.isEmpty) {
      return 'Please enter your IBAN number';
    } else if (!ibanRegExp.hasMatch(value)) {
      return 'Please enter a valid IBAN number';
    }
    return null;
  }
}
