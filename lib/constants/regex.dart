class Regex {
  static final bankAccountNumber = RegExp(r'^\d{8,20}$');
  static final iban = RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{1,30}$');
}
