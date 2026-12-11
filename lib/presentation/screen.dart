import 'dart:io';

abstract class Screen {
  String ask(String message) {
    _output(message);
    final input = _input();
    if (input != null && input.trim().isNotEmpty) {
      return input;
    }
    print('Please, type something.');
    return ask(message);
  }

  double askAmount() {
    _output('Amount: ');
    final input = _input();
    if (input != null) {
      final amount = double.tryParse(input);
      if (amount != null && amount > 0) {
        return amount;
      }
    }
    print('Please, enter a valid amount.');
    return askAmount();
  }

  void separator([int length = 60, String char = '=']) {
    print(char * length);
  }

  String choice(Map<String, String> options) {
    separator();
    for (final option in options.entries) {
      print('${option.key}: ${option.value}');
    }
    separator();
    final option = ask('Option: ');
    if (options.keys.contains(option)) {
      return option;
    }
    print('Please, select a valid option.');
    return choice(options);
  }

  void _output(String message) {
    stdout.write(message);
  }

  String? _input() {
    return stdin.readLineSync();
  }
}
