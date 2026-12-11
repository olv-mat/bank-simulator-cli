part of 'account.dart';

class BusinessAccount extends Account with Taxable {
  BusinessAccount(String name, String lastName, {super.id, super.balance})
    : super(AccountType.business, name, lastName);
}
