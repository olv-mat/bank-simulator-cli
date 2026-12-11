class AccountNotFoundException implements Exception {
  final String message;

  AccountNotFoundException([this.message = 'Account not found.']);

  @override
  String toString() {
    return '$runtimeType: $message';
  }
}
