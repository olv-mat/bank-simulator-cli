part of 'account.dart';

class SavingsAccount extends Account {
  static const double _interestRate = 0.05;

  SavingsAccount(String name, String lastName, {super.id, super.balance})
    : super(AccountType.savings, name, lastName);

  void earn() {
    deposit(balance * _interestRate);
  }
}
