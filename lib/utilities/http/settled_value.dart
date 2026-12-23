import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/common/paged_items.dart';

/// Whether the last load failed and none is running.
bool hasFailed(AsyncValue<Object?> value) => value.hasError && !value.isLoading;

/// Rows not loaded yet for the Hospital now selected read as loading, or as the failure of that load.
AsyncValue<PagedItems<T>> loadedRows<T>(AsyncValue<PagedItems<T>> value) => switch (value) {
  AsyncValue(value: PagedItems(isLoaded: false), :final error?, :final stackTrace?) => AsyncError(error, stackTrace),
  AsyncValue(value: PagedItems(isLoaded: false)) => const AsyncLoading(),
  _ => value,
};

/// A list that was empty before its latest load failed becomes that failure, where "nothing here" could be wrong.
AsyncValue<PagedItems<T>> failureOverEmpty<T>(AsyncValue<PagedItems<T>> value) => switch (value) {
  AsyncValue(:final error?, :final stackTrace?, value: PagedItems(items: [])) => AsyncError(error, stackTrace),
  _ => value,
};

/// The value of a load that finished well; null while it runs again or after it failed, whatever was loaded before.
T? settledValue<T>(AsyncValue<T?> value) => value.isLoading || value.hasError ? null : value.value;
