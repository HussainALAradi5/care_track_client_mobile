import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the last load failed and none is running.
bool hasFailed(AsyncValue<Object?> value) => value.hasError && !value.isLoading;

/// The value of a load that finished well; null while it runs again or after it failed, whatever was loaded before.
T? settledValue<T>(AsyncValue<T?> value) => value.isLoading || value.hasError ? null : value.value;
