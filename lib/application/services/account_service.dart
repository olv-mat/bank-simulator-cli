import 'package:bank_simulator_cli/application/events/account_events.dart';
import 'package:bank_simulator_cli/domain/errors/account_not_found_exception.dart';
import 'package:bank_simulator_cli/domain/models/accounts/account.dart';
import 'package:bank_simulator_cli/domain/repositories/account_repository.dart';

class AccountService {
  final AccountRepository _repository;
  final AccountEvents _events = AccountEvents();

  AccountService(this._repository);

  Stream<String> get stream => _events.stream;

  Future<List<Account>> findAll() async {
    return _repository.findAll();
  }

  Future<Account> findById(String id) async {
    final account = await _repository.findById(id);
    if (account == null) throw AccountNotFoundException();
    return account;
  }

  Future<void> add(Account account) async {
    await _repository.add(account);
    _events.emit('Account added successfully.');
  }

  Future<void> update(List<Account> targets) async {
    await _repository.update(targets);
    _events.emit('Accounts updated successfully.');
  }

  Future<void> delete(Account target) async {
    await _repository.delete(target);
    _events.emit('Account deleted successfully.');
  }
}
