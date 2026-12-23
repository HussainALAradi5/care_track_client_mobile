import 'dart:async';
import 'dart:collection';

/// Runs at most [limit] loads at once; the others wait their turn.
class LoadQueue {
  LoadQueue(this.limit);

  final int limit;
  final _waiting = Queue<Completer<void>>();
  var _running = 0;

  Future<T> run<T>(Future<T> Function() load) async {
    if (_running < limit) {
      _running++;
    } else {
      final turn = Completer<void>();
      _waiting.add(turn);
      await turn.future;
    }
    try {
      return await load();
    } finally {
      // The place goes straight to the next one, if any.
      _waiting.isEmpty ? _running-- : _waiting.removeFirst().complete();
    }
  }
}
