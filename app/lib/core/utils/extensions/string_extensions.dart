import 'package:intl/intl.dart';
import 'package:expense_simplified/core/utils/parser.dart';

extension StringExtensions on String {
  /// Capitalize only the first letter of the string
  String get capitalize {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  /// Capitalize the first letter of every word in the string
  String get capitalizeAll {
    if (isEmpty) return this;
    return split(' ').map((word) => word.isEmpty ? word : word[0].toUpperCase() + word.substring(1).toLowerCase()).join(' ');
  }

  String defaultIfZero([String defaultValue = '- -']) {
    return this == '0' ? defaultValue : this;
  }

  String defaultIf([String ifValue = '0', String defaultValue = '- -']) {
    return ifValue == this ? defaultValue : this;
  }
}

extension DateFormatting on String {
  /// Converts a date string from [fromFormat] (defaults to ISO 8601)
  /// into the given [toFormat].
  ///
  /// Returns `null` if parsing fails.
  String? toFormattedDate(String toFormat, {String? fromFormat}) {
    try {
      DateTime date;
      if (fromFormat != null) {
        date = DateFormat(fromFormat).parse(this);
      } else {
        date = DateTime.parse(this); // Assumes ISO 8601
      }
      return DateFormat(toFormat).format(date);
    } catch (_) {
      return null;
    }
  }
}

extension MyStringExtensions on String? {
  /// Capitalize only the first character
  String? get capitalizeFirstChar {
    final text = this;
    if (text == null || text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Capitalize every word (like a name)
  String? get capitalizeAll {
    final text = this;
    if (text == null || text.isEmpty) return text;
    return text
        .split(' ')
        .map((word) => word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  /// Small first char 
  String? get smallFirstChar {
    final text = this;
    if (text == null || text.isEmpty) return text;
    return text[0].toLowerCase() + text.substring(1);
  }

  /// Normalizes a string for safe comparisons by removing case,
  /// spaces, and non-alphanumeric characters.
  String get normalizeForCompare {
    if (this == null) return '';
    return this!.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  /// Returns the first integer found in the string
  int? firstInteger({bool ignoreCommas = false}) {
    if (ignoreCommas) {
      final match = RegExp(r'\d+').firstMatch(this?.replaceAll(',', '') ?? '');
      return match == null ? null : int.parse(match.group(0)!);
    }
    final match = RegExp(r'\d+').firstMatch(this ?? '');
    return match == null ? null : int.parse(match.group(0)!);
  }

  /// Replaces the first integer found in the string with the result of the given function
  String replaceFirstInteger(String Function(int) fn, {bool ignoreCommas = false}) {
    final str = (ignoreCommas ? (this?.replaceAll(',', '') ?? this) : (this ?? '')) ?? '';
    final match = RegExp(r'\d+').firstMatch(str);
    if (match == null) return str;
    final newVal = fn(int.parse(match.group(0)!));
    return str.replaceRange(match.start, match.end, newVal);
  }

  /// Returns the initials of a string (up to 2 characters)
  String get initial {
    if (this == null || this!.isEmpty) return '';
    List<String> words = this!.trim().split(' ');
    if (words.length > 1) {
      return (words[0][0] + words[1][0]).toUpperCase();
    }
    return words[0][0].toUpperCase();
  }

  String replaceLast(String s, String t) {
    if (this == null) return '';
    final index = this!.lastIndexOf(s);
    if (index == -1) return this!;
    return this!.substring(0, index) + t + this!.substring(index + s.length);
  }

  String? get replaceExtraCodes => this?.replaceAll('', '\u200B');

  String? get first => (this?.length ?? 0) > 0 ? this![0] : null;
  String? get second => (this?.length ?? 0) > 1 ? this![1] : null;
  String? get third => (this?.length ?? 0) > 2 ? this![2] : null;
  String? get secondLast => (this?.length ?? 0) > 1 ? this![this!.length - 2] : null;
  String? get thirdLast => (this?.length ?? 0) > 2 ? this![this!.length - 3] : null;
  String? get last => (this?.length ?? 0) > 0 ? this![this!.length - 1] : null;
}

extension TimeFormatExtension on String {
  String toAmPm() {
    try {
      final parts = split(':');
      int hour = int.parse(parts[0]);
      final int minute = int.parse(parts[1]);
      final period = hour >= 12 ? 'PM' : 'AM';
      hour = hour % 12;
      if (hour == 0) hour = 12;
      final minuteStr = minute.toString().padLeft(2, '0');
      return '$hour:$minuteStr $period';
    } catch (e) {
      return this;
    }
  }
}

extension StringExtn on String {
  String get secureIdNumber => replaceRange(0, (length / 3).toInt().clamp(0, length), '******');

  double get parsePercentage => (Parser.toDouble(replaceAll('%', '')) ?? 0) / 100;
}

/// Extension on [String] to remove the UUID prefix from the file name.
extension FileNameExtension on String? {
  String get removeUuidPrefix {
    if (this == null) return '';
    final regex = RegExp(
      r'^[0-9a-fA-F]{8}-'
      r'[0-9a-fA-F]{4}-'
      r'[0-9a-fA-F]{4}-'
      r'[0-9a-fA-F]{4}-'
      r'[0-9a-fA-F]{12}_',
    );
    return this!.replaceFirst(regex, '');
  }
}

/// Extension on [String]
extension StringX on String? {
  /// Returns the string if it is not empty, otherwise returns the other string.
  String ifNullOrEmptyUse(String? other) => this?.isNotEmpty == true ? this! : (other ?? '');
}

extension StringCaseExtensions on String {
  String get toCamelCase {
    final cleaned = replaceAll(RegExp(r'[^\w\s]'), ' ').trim();
    if (cleaned.isEmpty) return '';
    final words = cleaned.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return '';
    final first = words.first.toLowerCase();
    final rest = words.skip(1).map((w) => '${w[0].toUpperCase()}${w.substring(1).toLowerCase()}');
    return ([first, ...rest]).join();
  }

  String get toSnakeCase {
    final cleaned = replaceAll(RegExp(r'[^\w\s]'), ' ').trim();
    if (cleaned.isEmpty) return '';
    final words = cleaned
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .map((w) => w.toLowerCase())
        .toList();
    return words.join('_');
  }

  String get toTitleCase {
    return split(
      RegExp(r'\s+'),
    ).map((w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}').join(' ');
  }
}
