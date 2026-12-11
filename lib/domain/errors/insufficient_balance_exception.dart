class InsufficientBalanceException implements Exception {
  final String message;

  InsufficientBalanceException([this.message = 'Insufficient balance.']);

  @override
  String toString() {
    return '$runtimeType: $message';
  }
}
