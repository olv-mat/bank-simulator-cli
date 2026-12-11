import 'dart:math';

import 'package:bank_simulator_cli/domain/enums/account_type.dart';
import 'package:bank_simulator_cli/domain/enums/transaction_status.dart';
import 'package:bank_simulator_cli/domain/errors/insufficient_balance_exception.dart';
import 'package:bank_simulator_cli/domain/models/transactions/transaction.dart';

part 'business_account.dart';
part 'checking_account.dart';
part 'investment_account.dart';
part 'salary_account.dart';
part 'savings_account.dart';
part 'taxable.dart';

sealed class Account {
  static String _id() => (Random().nextInt(900000) + 100000).toString();

  final String id;
  final AccountType type;
  final String name;
  final String lastName;
  double _balance;

  Account(this.type, this.name, this.lastName, {String? id, this._balance = 0})
    : id = id ?? _id();

  double get balance => _balance;
  double get availableBalance => _balance;

  Deposit deposit(double amount) {
    _balance += amount;
    return Deposit(amount, TransactionStatus.success, id);
  }

  Withdrawal withdraw(double amount) {
    if (availableBalance < amount) throw InsufficientBalanceException();
    _balance -= amount;
    return Withdrawal(amount, TransactionStatus.success, id);
  }

  Transfer transfer(Account to, double amount) {
    withdraw(amount);
    to.deposit(amount);
    return Transfer(amount, TransactionStatus.success, id, to.id);
  }

  @override
  String toString() {
    final formattedBalance = _balance.toStringAsFixed(2);
    return 'Account $id of $name $lastName with a balance of $formattedBalance.';
  }
}
