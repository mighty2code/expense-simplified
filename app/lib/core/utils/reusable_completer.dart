import 'dart:async';
import 'package:expense_simplified/core/utils/logger.dart';

/// A Completer that can be reset and reused after completion.
/// Useful for scenarios where you want a reusable Future/Completer cycle.
class ReusableCompleter<T> implements Completer<T> {
  /// Internal Completer instance.
  Completer<T> _completer = Completer<T>();

  /// Completes the current future with [value] if not already completed.
  @override
  void complete([FutureOr<T>? value]) {
    if (!isCompleted) _completer.complete(value);
  }

  /// Completes the current future with an [error] if not already completed.
  @override
  void completeError(Object error, [StackTrace? stackTrace]) {
    if (!isCompleted) _completer.completeError(error, stackTrace);
  }

  /// Returns the current future being managed by this completer.
  @override
  Future<T> get future => _completer.future;

  /// Returns true if the current future has already been completed.
  @override
  bool get isCompleted => _completer.isCompleted;

  /// Resets the completer to a new future if the current one is completed.
  void reset() {
    if (isCompleted) {
      _completer = Completer<T>();
    } else {
      Log.d('Cannot reset: future not completed yet.');
    }
  }

  /// Forcefully resets the completer, it completes the old future with an error if not completed.
  void forceReset() {
    if (!isCompleted) {
      Log.w('Force reset called before previous future completed.');
      _completer.completeError(StateError('Force reset called before previous future completed.'));
    }
    _completer = Completer<T>();
  }
}
