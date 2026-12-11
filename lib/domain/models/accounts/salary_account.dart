part of 'account.dart';

class SalaryAccount extends Account {
  final String company;
  final String ein;

  SalaryAccount(
    String name,
    String lastName,
    this.company,
    this.ein, {
    super.id,
    super.balance,
  }) : super(AccountType.salary, name, lastName);
}
