part of 'transaction.dart';

class Withdrawal extends Transaction {
  final String from;

  Withdrawal(
    double amount,
    TransactionStatus status,
    this.from, {
    super.id,
    super.date,
  }) : super(TransactionType.withdrawal, amount, status);
}
