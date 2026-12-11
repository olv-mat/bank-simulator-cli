part of 'transaction.dart';

class Transfer extends Transaction {
  final String from;
  final String to;

  Transfer(
    double amount,
    TransactionStatus status,
    this.from,
    this.to, {
    super.id,
    super.date,
  }) : super(TransactionType.transfer, amount, status);
}
