import 'dart:io';

import 'package:bank_simulator_cli/application/services/account_service.dart';
import 'package:bank_simulator_cli/application/services/transaction_service.dart';
import 'package:bank_simulator_cli/domain/errors/account_not_found_exception.dart';
import 'package:bank_simulator_cli/domain/errors/insufficient_balance_exception.dart';
import 'package:bank_simulator_cli/domain/models/accounts/account.dart';
import 'package:bank_simulator_cli/presentation/screen.dart';
import 'package:http/http.dart';

class MainScreen extends Screen {
  final AccountService _accountService;
  final TransactionService _transactionService;
  late final _actions = <String, (String, Future<void> Function())>{
    '1': ('Display Accounts', _find),
    '2': ('Search Account', _findOne),
    '3': ('Add Account', _add),
    '4': ('Delete Account', _delete),
    '5': ('Deposit', _deposit),
    '6': ('Withdraw', _withdraw),
    '7': ('Transfer', _transfer),
  };

  MainScreen(this._accountService, this._transactionService) {
    _accountService.stream.listen((event) => print(event));
    _transactionService.stream.listen((event) => print(event));
  }

  Future<void> menu() async {
    separator();
    print('Bank Simulator');
    final exitKey = '8';
    while (true) {
      final option = choice({
        for (final action in _actions.entries) action.key: action.value.$1,
        exitKey: 'Exit',
      });
      if (option == exitKey) return;
      try {
        await _actions[option]!.$2();
      } on ClientException catch (e) {
        print('Unable to connect to the server ${e.uri}, please try again.');
      } on HttpException catch (e) {
        print(e.message);
      } on AccountNotFoundException catch (e) {
        print(e.message);
      } on InsufficientBalanceException catch (e) {
        print(e.message);
      } on Exception catch (e) {
        print('An exception occurred, please try again later.');
        print(e.toString());
      } on Error catch (e) {
        print('An error occurred, please try again later.');
        print(e.toString());
      } finally {
        print(DateTime.now());
      }
    }
  }

  Future<void> _find() async {
    final accounts = await _accountService.findAll();
    _display(accounts);
  }

  Future<void> _findOne() async {
    final account = await _accountService.findById(ask('Account: '));
    _display([account]);
  }

  Future<void> _add() async {
    final name = ask('Name: ');
    final lastName = ask('Last Name: ');
    final types = {
      '1': ('Business Account', () => BusinessAccount(name, lastName)),
      '2': ('Checking Account', () => CheckingAccount(name, lastName)),
      '3': ('Investment Account', () => InvestmentAccount(name, lastName)),
      '4': (
        'Salary Account',
        () => SalaryAccount(
          name,
          lastName,
          ask('Company: '),
          ask('Employer Identification Number: '),
        ),
      ),
      '5': ('Savings Account', () => SavingsAccount(name, lastName)),
    };
    final option = choice({
      for (final entry in types.entries) entry.key: entry.value.$1,
    });
    final account = types[option]!.$2();
    await _accountService.add(account);
  }

  Future<void> _delete() async {
    final account = await _accountService.findById(ask('Account: '));
    await _accountService.delete(account);
  }

  Future<void> _deposit() async {
    final to = await _accountService.findById(ask('To: '));
    final amount = askAmount();
    await _transactionService.deposit(to, amount);
    await _accountService.update([to]);
  }

  Future<void> _withdraw() async {
    final from = await _accountService.findById(ask('From: '));
    final amount = askAmount();
    await _transactionService.withdraw(from, amount);
    await _accountService.update([from]);
  }

  Future<void> _transfer() async {
    final from = await _accountService.findById(ask('From: '));
    final to = await _accountService.findById(ask('To: '));
    final amount = askAmount();
    await _transactionService.transfer(from, to, amount);
    await _accountService.update([from, to]);
  }

  void _display(List<Account> accounts) {
    separator();
    for (var account in accounts) {
      print(account.toString());
    }
    separator();
  }
}
