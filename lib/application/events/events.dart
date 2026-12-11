import 'dart:async';

abstract class Events {
  final StreamController<String> _controller =
      StreamController<String>.broadcast(sync: true);

  Stream<String> get stream => _controller.stream;

  void emit(String event) {
    _controller.add(event);
  }
}
