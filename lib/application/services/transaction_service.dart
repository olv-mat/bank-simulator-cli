import 'package:bank_simulator_cli/application/events/transaction_events.dart';
import 'package:bank_simulator_cli/domain/models/accounts/account.dart';
import 'package:bank_simulator_cli/domain/repositories/transaction_repository.dart';

class TransactionService {
  final TransactionRepository _repository;
  final TransactionEvents _events = TransactionEvents();

  TransactionService(this._repository);

  Stream<String> get stream => _events.stream;

  Future<void> deposit(Account to, double amount) async {
    final deposit = to.deposit(amount);
    await _repository.add(deposit);
    _events.emit('Deposit finished successfully.');
  }

  Future<void> withdraw(Account from, double amount) async {
    final withdrawal = from.withdraw(amount);
    await _repository.add(withdrawal);
    _events.emit('Withdrawal finished successfully.');
  }

  Future<void> transfer(Account from, Account to, double amount) async {
    final transfer = from.transfer(to, amount);
    await _repository.add(transfer);
    _events.emit('Transfer finished successfully.');
  }
}
