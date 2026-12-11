import 'dart:convert';

import 'package:bank_simulator_cli/domain/models/transactions/transaction.dart';
import 'package:bank_simulator_cli/domain/repositories/transaction_repository.dart';
import 'package:bank_simulator_cli/infrastructure/gist/gist_client.dart';
import 'package:bank_simulator_cli/infrastructure/gist/mappers/transaction_mapper.dart';

class GistTransactionRepository implements TransactionRepository {
  final GistClient _client;

  GistTransactionRepository(this._client);

  @override
  Future<void> add(Transaction transaction) async {
    final transactions = await _fetch();
    transactions.add(transaction);
    await _replace(transactions);
  }

  List<Transaction> _decode(String content) {
    final transactions = json.decode(content) as List<dynamic>;
    return transactions
        .cast<Map<String, dynamic>>()
        .map((transaction) => TransactionMapper.fromMap(transaction))
        .toList();
  }

  String _encode(List<Transaction> transactions) {
    return const JsonEncoder.withIndent('  ')
        .convert(transactions.map(TransactionMapper.toMap).toList());
  }

  Future<List<Transaction>> _fetch() async {
    return _decode(await _client.read());
  }

  Future<void> _replace(List<Transaction> transactions) async {
    await _client.write(_encode(transactions));
  }
}
