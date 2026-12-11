import 'package:bank_simulator_cli/domain/models/transactions/transaction.dart';

abstract class TransactionRepository {
  Future<void> add(Transaction transaction);
}
