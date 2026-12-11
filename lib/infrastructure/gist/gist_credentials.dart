import 'package:dotenv/dotenv.dart';

class GistCredentials {
  GistCredentials._();

  static Map<String, String?> load() {
    final environment = DotEnv(includePlatformEnvironment: true)..load();
    return {
      'gistAccountsUrl': environment['GIST_ACCOUNTS_URL'],
      'gistTransactionsUrl': environment['GIST_TRANSACTIONS_URL'],
      'gistAccessToken': environment['GIST_ACCESS_TOKEN'],
    };
  }
}
