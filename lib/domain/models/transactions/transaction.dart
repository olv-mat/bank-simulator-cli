import 'package:bank_simulator_cli/domain/enums/transaction_status.dart';
import 'package:bank_simulator_cli/domain/enums/transaction_type.dart';
import 'package:uuid/uuid.dart';

part 'deposit.dart';
part 'transfer.dart';
part 'withdrawal.dart';

sealed class Transaction {
  late final String id;
  late final String date;
  final TransactionType type;
  final double amount;
  final TransactionStatus status;

  Transaction(this.type, this.amount, this.status, {String? id, String? date}) {
    this.id = id ?? Uuid().v4();
    this.date = date ?? DateTime.now().toIso8601String();
  }
}
