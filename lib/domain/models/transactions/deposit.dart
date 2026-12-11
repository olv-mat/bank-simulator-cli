part of 'transaction.dart';

class Deposit extends Transaction {
  final String to;

  Deposit(
    double amount,
    TransactionStatus status,
    this.to, {
    super.id,
    super.date,
  }) : super(TransactionType.deposit, amount, status);
}
