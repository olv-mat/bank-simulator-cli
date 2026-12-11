import 'package:bank_simulator_cli/domain/enums/transaction_status.dart';
import 'package:bank_simulator_cli/domain/enums/transaction_type.dart';
import 'package:bank_simulator_cli/domain/models/transactions/transaction.dart';

class TransactionMapper {
  static Transaction fromMap(Map<String, dynamic> map) {
    final type = TransactionType.values.byName(map['type'] as String);
    final id = map['id'] as String;
    final date = map['date'] as String;
    final amount = map['amount'] as double;
    final status = TransactionStatus.values.byName(map['status'] as String);

    return switch (type) {
      TransactionType.deposit => Deposit(
        amount,
        status,
        map['to'] as String,
        id: id,
        date: date,
      ),
      TransactionType.withdrawal => Withdrawal(
        amount,
        status,
        map['from'] as String,
        id: id,
        date: date,
      ),
      TransactionType.transfer => Transfer(
        amount,
        status,
        map['from'] as String,
        map['to'] as String,
        id: id,
        date: date,
      ),
    };
  }

  static Map<String, dynamic> toMap(Transaction transaction) {
    final specific = switch (transaction) {
      Deposit(:final to) => {'to': to},
      Withdrawal(:final from) => {'from': from},
      Transfer(:final to, :final from) => {'to': to, 'from': from},
    };
    return {
      'id': transaction.id,
      'date': transaction.date,
      'type': transaction.type.name,
      'amount': transaction.amount,
      'status': transaction.status.name,
      ...specific,
    };
  }
}
