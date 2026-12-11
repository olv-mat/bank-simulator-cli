part of 'account.dart';

class InvestmentAccount extends Account with Taxable {
  InvestmentAccount(String name, String lastName, {super.id, super.balance})
    : super(AccountType.investment, name, lastName);
}
