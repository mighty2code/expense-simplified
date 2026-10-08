extension SafeJsonParseExtOnMap<T> on T Function(Map<String, dynamic>) {
  T? safeParse(dynamic json) {
    if (json != null && json is Map<String, dynamic>) {
      return this(json);
    }
    return null;
  }
}

extension SafeJsonParseExtOnList<T> on T Function(List<dynamic>) {
  T? safeParse(dynamic json) {
    if (json != null && json is List<dynamic>) {
      return this(json);
    }
    return null;
  }
}

extension SafeJsonQueryParam on Map<String, dynamic> {
  Map<String, String> get toQueryParams {
    return map((key, value) => MapEntry(key, value?.toString() ?? ""))..clean();
  }
}

extension MapCleaner on Map<String, dynamic> {
  Map<String, dynamic> clean() {
    removeWhere((key, value) => value == null || (value is String && value.trim().isEmpty));
    return this;
  }

  bool hasData(String key) =>
      !(this[key] == null || (this[key] is String && this[key].trim().isEmpty));
}

/// Safe list access helpers that return `null` instead of throwing
/// when the index is out of bounds.
extension SafeFetchNullableList<T> on List<T>? {
  T? get firstElement => this != null && this!.isNotEmpty ? this![0] : null;
  T? get secondElement => this != null && this!.length >= 2 ? this![1] : null;
  T? get thirdElement => this != null && this!.length >= 3 ? this![2] : null;
  T? get fourthElement => this != null && this!.length >= 4 ? this![3] : null;
  T? get lastElement => this != null && this!.isNotEmpty ? this![this!.length - 1] : null;
  T? get secondLastElement => this != null && this!.length >= 2 ? this![this!.length - 2] : null;
  T? get thirdLastElement => this != null && this!.length >= 3 ? this![this!.length - 3] : null;
  T? get fourthLastElement => this != null && this!.length >= 4 ? this![this!.length - 4] : null;

  List<T> replaceWhere(bool Function(T) test, T Function(T) update) {
    if (this == null) return [];
    return this!.map((item) => test(item) ? update(item) : item).toList();
  }
}

/// Extension on [List]
extension ListX<T> on List<T>? {
  List<T> ifNullOrEmptyUse(List<T>? other) => this?.isNotEmpty == true ? this! : (other ?? []);

  T? firstWhereOrNull(bool Function(T element) test) {
    if (this == null) return null;
    try {
      return this!.firstWhere(test);
    } catch (e) {
      return null;
    }
  }
}

/// Extension on [List]
extension NullableListX<T> on List<T?>? {
  List<T> get removeNull => this?.whereType<T>().toList() ?? [];
}

/// Extension on [Iterable]
extension NullableIterableX<T> on Iterable<T?>? {
  Iterable<T> get removeNull => this?.whereType<T>() ?? [];
}
