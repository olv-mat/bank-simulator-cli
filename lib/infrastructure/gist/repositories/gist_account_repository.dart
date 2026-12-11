import 'dart:convert';

import 'package:bank_simulator_cli/domain/models/accounts/account.dart';
import 'package:bank_simulator_cli/domain/repositories/account_repository.dart';
import 'package:bank_simulator_cli/infrastructure/gist/gist_client.dart';
import 'package:bank_simulator_cli/infrastructure/gist/mappers/account_mapper.dart';

class GistAccountRepository implements AccountRepository {
  final GistClient _client;

  GistAccountRepository(this._client);

  @override
  Future<List<Account>> findAll() async {
    return _fetch();
  }

  @override
  Future<Account?> findById(String id) async {
    final accounts = await _fetch();
    return accounts.where((account) => account.id == id).firstOrNull;
  }

  @override
  Future<void> add(Account account) async {
    final accounts = await _fetch();
    accounts.add(account);
    return _replace(accounts);
  }

  @override
  Future<void> update(List<Account> targets) async {
    final accounts = await _fetch();
    final positions = {
      for (var i = 0; i < accounts.length; i++) accounts[i].id: i,
    };
    for (final account in targets) {
      final i = positions[account.id];
      if (i != null) accounts[i] = account;
    }
    return _replace(accounts);
  }

  @override
  Future<void> delete(Account target) async {
    final accounts = await _fetch();
    accounts.removeAt(
      accounts.indexWhere((account) => account.id == target.id),
    );
    return _replace(accounts);
  }

  List<Account> _decode(String content) {
    final accounts = json.decode(content) as List<dynamic>;
    return accounts
        .cast<Map<String, dynamic>>()
        .map((account) => AccountMapper.fromMap(account))
        .toList();
  }

  String _encode(List<Account> accounts) {
    return const JsonEncoder.withIndent('  ')
        .convert(accounts.map(AccountMapper.toMap).toList());
  }

  Future<List<Account>> _fetch() async {
    return _decode(await _client.read());
  }

  Future<void> _replace(List<Account> accounts) async {
    return _client.write(_encode(accounts));
  }
}
