import 'package:bank_simulator_cli/domain/models/accounts/account.dart';

abstract class AccountRepository {
  Future<List<Account>> findAll();
  Future<Account?> findById(String id);
  Future<void> add(Account account);
  Future<void> update(List<Account> targets);
  Future<void> delete(Account target);
}
