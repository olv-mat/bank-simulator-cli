import 'package:bank_simulator_cli/application/services/account_service.dart';
import 'package:bank_simulator_cli/application/services/transaction_service.dart';
import 'package:bank_simulator_cli/infrastructure/gist/gist_client.dart';
import 'package:bank_simulator_cli/infrastructure/gist/gist_credentials.dart';
import 'package:bank_simulator_cli/infrastructure/gist/repositories/gist_account_repository.dart';
import 'package:bank_simulator_cli/infrastructure/gist/repositories/gist_transaction_repository.dart';
import 'package:bank_simulator_cli/presentation/main_screen.dart';

Future<void> main() async {
  final credentials = GistCredentials.load();
  final accountsUrl = credentials['gistAccountsUrl']!;
  final transactionsUrl = credentials['gistTransactionsUrl']!;
  final accessToken = credentials['gistAccessToken']!;
  await MainScreen(
    AccountService(
      GistAccountRepository(
        GistClient(accountsUrl, accessToken, 'accounts.json'),
      ),
    ),
    TransactionService(
      GistTransactionRepository(
        GistClient(transactionsUrl, accessToken, 'transactions.json'),
      ),
    ),
  ).menu();
}
