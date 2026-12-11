part of 'account.dart';

mixin Taxable on Account {
  static const double _taxRate = 0.03;

  double calculateTax(double amount) {
    return amount * _taxRate;
  }

  @override
  Deposit deposit(double amount) {
    return super.deposit(amount - calculateTax(amount));
  }

  @override
  Withdrawal withdraw(double amount) {
    return super.withdraw(amount + calculateTax(amount));
  }
}
