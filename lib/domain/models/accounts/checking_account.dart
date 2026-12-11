part of 'account.dart';

class CheckingAccount extends Account {
  static const double _overdraftLimit = 300;

  CheckingAccount(String name, String lastName, {super.id, super.balance})
    : super(AccountType.checking, name, lastName);

  @override
  double get availableBalance => super.availableBalance + _overdraftLimit;
}
