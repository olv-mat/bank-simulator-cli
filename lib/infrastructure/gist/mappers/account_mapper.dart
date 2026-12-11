import 'package:bank_simulator_cli/domain/enums/account_type.dart';
import 'package:bank_simulator_cli/domain/models/accounts/account.dart';

class AccountMapper {
  static Account fromMap(Map<String, dynamic> map) {
    final type = AccountType.values.byName(map['type'] as String);
    final id = map['id'] as String;
    final name = map['name'] as String;
    final lastName = map['lastName'] as String;
    final balance = map['balance'] as double;

    return switch (type) {
      AccountType.business => BusinessAccount(
        name,
        lastName,
        id: id,
        balance: balance,
      ),
      AccountType.checking => CheckingAccount(
        name,
        lastName,
        id: id,
        balance: balance,
      ),
      AccountType.investment => InvestmentAccount(
        name,
        lastName,
        id: id,
        balance: balance,
      ),
      AccountType.salary => SalaryAccount(
        name,
        lastName,
        map['company'] as String,
        map['ein'] as String,
        id: id,
        balance: balance,
      ),
      AccountType.savings => SavingsAccount(
        name,
        lastName,
        id: id,
        balance: balance,
      ),
    };
  }

  static Map<String, dynamic> toMap(Account account) => {
    'id': account.id,
    'type': account.type.name,
    'name': account.name,
    'lastName': account.lastName,
    'balance': account.balance,
    if (account is SalaryAccount) ...{
      'company': account.company,
      'ein': account.ein,
    },
  };
}
