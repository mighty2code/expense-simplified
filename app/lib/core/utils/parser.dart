import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'extensions.dart';

class Parser {
  /// Converts [value] to a num.
  /// Returns the converted num, or null if conversion fails.
  static num? toNum(dynamic value) {
    if (value == null) return null;

    if (value is num || value is double || value is int) {
      return value;
    } else if (value is String) {
      var v = num.tryParse(value);
      if (v == null) {
        debugPrint(
          "Can't parse double from String - '$value'. [${getTrace()}] [Parser.toNum]",
        );
      }
      return v;
    } else {
      debugPrint(
        "Unsupported type (${value.runtimeType}) for conversion to double from value - $value. [${getTrace()}] [Parser.toNum]",
      );
      return null;
    }
  }

  /// Converts [value] to a double.
  /// Returns the converted double, or null if conversion fails.
  static double? toDouble(dynamic value) {
    if (value == null) return null;

    if (value is double) {
      return value;
    } else if (value is int) {
      return value.toDouble();
    } else if (value is String) {
      var v = double.tryParse(value);
      if (v == null) {
        debugPrint(
          "Can't parse double from String - '$value'. [${getTrace()}] [Parser.toDouble]",
        );
      }
      return v;
    } else {
      debugPrint(
        "Unsupported type (${value.runtimeType}) for conversion to double from value - $value. [${getTrace()}] [Parser.toDouble]",
      );
      return null;
    }
  }

  /// Converts [value] to an int.
  /// Returns the converted int, or null if conversion fails.
  static int? toInt(dynamic value) {
    if (value == null) return null;

    if (value is int) {
      return value;
    } else if (value is double) {
      return value.toInt();
    } else if (value is String) {
      if (value.isEmpty) return null;
      var v = int.tryParse(value);
      if (v == null) {
        var d = double.tryParse(value);
        if (d != null) return d.toInt();
        debugPrint(
          "Can't parse int from String - '$value'. [${getTrace()}] [Parser.toInt]",
        );
      }
      return v;
    } else {
      debugPrint(
        "Unsupported type (${value.runtimeType}) for conversion to int from value - $value. [${getTrace()}] [Parser.toInt]",
      );
      return null;
    }
  }

  /// Converts [value] to a String.
  /// Returns the converted String, or null if conversion fails.
  /// (Named toStr to avoid conflicts with the instance method [toString].)
  static String? toStr(dynamic value) {
    if (value == null) return null;

    if (value is String) {
      return value;
    } else if (value != null) {
      var v = value.toString();
      if (v.isEmpty) {
        debugPrint(
          "Resulting string is empty after converting value - $value. [${getTrace()}] [Parser.toStr]",
        );
      }
      return v;
    } else {
      debugPrint(
        "Can't convert null to String. [${getTrace()}] [Parser.toStr]",
      );
      return null;
    }
  }

  /// Converts [value] to an bool.
  /// Returns the converted bool, or null if conversion fails.
  static bool? toBool(dynamic value) {
    if (value == null) return null;

    if (value is bool) {
      return value;
    }
    if (value is int) {
      return value != 0;
    } else if (value is double) {
      return value != 0;
    } else if (value is String) {
      var v = bool.tryParse(value);
      if (v == null) {
        debugPrint(
          "Can't parse bool from String - '$value'. [${getTrace()}] [Parser.toBool]",
        );
      }
      return v;
    } else {
      debugPrint(
        "Unsupported type (${value.runtimeType}) for conversion to bool from value - $value. [${getTrace()}] [Parser.toBool]",
      );
      return null;
    }
  }

  /// Converts [value] to a List.
  /// Returns the converted List, or null if conversion fails.
  static List<T>? toList<T>(dynamic value) {
    if (value == null) return null;

    if (value is List) {
      List<T> list = [];
      for (final item in value) {
        if (item is T) {
          list.add(item);
        } else {
          debugPrint(
            "Skipping invalid entry: $item is ${item.runtimeType}, Expected $T [${getTrace()}] [Parser.toList]",
          );
        }
      }
      return list;
    } else if (value is T) {
      return [value];
    } else {
      debugPrint(
        "Unsupported type (${value.runtimeType}) for conversion to List from value - $value. [${getTrace()}] [Parser.toList]",
      );
      return null;
    }
  }

    /// Converts [value] to a List.
  /// Returns the converted List, or null if conversion fails.
  static List<T>? toListFromJsonList<T>(dynamic value, T Function(Map<String, dynamic>) fromJson) {
    if (value == null) return null;

    if (value is List) {
      List<T> list = [];
      for (final jsonObject in value) {
        T? item = fromJson.safeParse(jsonObject);
        if (item != null) {
          list.add(item);
        }
      }
      return list;
    } else if (value is T) {
      return [value];
    } else {
      debugPrint(
        "Unsupported type (${value.runtimeType}) for conversion to List<T> from value - $value. [${getTrace()}] [Parser.toListFromJsonList]",
      );
      return null;
    }
  }

  /// Converts [value] to a Map.
  /// Returns the converted Map, or null if conversion fails.
  static Map<K, V>? toMap<K, V>(dynamic value) {
    if (value == null) return null;

    if (value is Map) {
      final Map<K, V> result = {};

      value.forEach((key, val) {
        if (key is K && val is V) {
          result[key] = val;
        } else {
          debugPrint(
            "Skipping invalid entry: Key ($key) is ${key.runtimeType}, Value ($val) is ${val.runtimeType}. Expected <$K, $V> [${getTrace()}] [Parser.toMap]",
          );
        }
      });

      return result;
    } else {
      debugPrint(
        "Unsupported type (${value.runtimeType}) for conversion to Map - $value. [${getTrace()}] [Parser.toMap]",
      );
      return null;
    }
  }

  /// Converts [value] to a DateTime.
  /// Returns the converted DateTime, or null if conversion fails.
  static DateTime? toDateTime(dynamic value, {String? fromFormat, bool toLocal = false}) {
    if (value == null) return null;

    try {
      if (value is DateTime) {
        return toLocal ? value.toLocal() : value;
      } else if (value is String && value.isNotEmpty) {
        DateTime? dt;
        if (fromFormat != null) {
          dt = DateFormat(fromFormat).parse(value, true);
        } else {
          dt = DateTime.tryParse(value);
        }
        if (dt == null) {
          debugPrint(
            "Failed to parse DateTime - $value [${getTrace()}] [Parser.toDateTime]",
          );
          return null;
        }
        return toLocal ? dt.toLocal() : dt;
      }

      debugPrint(
        "Invalid DateTime value - $value [${getTrace()}] [Parser.toDateTime]",
      );
      return null;
    } catch (e) {
      debugPrint(
        "Exception parsing DateTime - $value | $e [${getTrace()}] [Parser.toDateTime]",
      );
      return null;
    }
  }

  static String getTrace({int n = 3}) {
    // Get the current trace and convert to list of lines
    final List<String> lines = StackTrace.current.toString().split('\n');
    // We skip '0' because frame #0 is always this 'getTrace' function itself
    return lines.skip(1).take(n).join('\n');
  }

  static TimeOfDay stringToTimeofDay(String? time) {
    if (time == null || time.trim().isEmpty) {
      return const TimeOfDay(hour: 0, minute: 0);
    }

    time = time.trim().toUpperCase();

    try {
      // Case 1: 12-hour format (AM/PM)
      if (time.contains('AM') || time.contains('PM')) {
        final isPM = time.contains('PM');
        final cleaned = time.replaceAll(RegExp(r'AM|PM'), '').trim();
        final parts = cleaned.split(':');

        int hour = int.parse(parts[0]);
        int minute = int.parse(parts[1]);

        if (isPM && hour != 12) hour += 12;
        if (!isPM && hour == 12) hour = 0;

        return TimeOfDay(hour: hour, minute: minute);
      }

      // Case 2: 24-hour format (HH:mm or HH:mm:ss)
      final parts = time.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      return TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      return const TimeOfDay(hour: 0, minute: 0);
    }
  }

  /// Converts [value] to local TimeOfDay.
  /// Supports:
  /// - DateTime / UTC DateTime String
  /// - 24-hour UTC time-only ("14:30", "14:30:00")
  /// - 12-hour UTC time-only ("2:30 PM")
  static TimeOfDay? toTime(dynamic value) {
    if (value == null) return null;

    try {
      if (value is TimeOfDay) return value;

      if (value is DateTime) {
        return _toLocalTime(value);
      }

      if (value is String) {
        final time = value.trim();
        if (time.isEmpty) return null;

        // Full DateTime / UTC string
        final dt = DateTime.tryParse(time);
        if (dt != null) {
          return _toLocalTime(dt);
        }

        final upper = time.toUpperCase();

        int hour;
        int minute;

        // 12-hour format
        if (upper.contains('AM') || upper.contains('PM')) {
          final isPM = upper.contains('PM');
          final cleaned =
          upper.replaceAll(RegExp(r'AM|PM'), '').trim();

          final parts = cleaned.split(':');

          hour = int.parse(parts[0]);
          minute =
          parts.length > 1 ? int.parse(parts[1]) : 0;

          if (isPM && hour != 12) hour += 12;
          if (!isPM && hour == 12) hour = 0;
        }
        // 24-hour format
        else if (upper.contains(':')) {
          final parts = upper.split(':');

          hour = int.parse(parts[0]);
          minute =
          parts.length > 1 ? int.parse(parts[1]) : 0;
        } else {
          return null;
        }

        if (!_isValidTime(hour, minute)) return null;

        // Assume API sends UTC time-only
        final now = DateTime.now();

        return _toLocalTime(
          DateTime.utc(
            now.year,
            now.month,
            now.day,
            hour,
            minute,
          ),
        );
      }

      debugPrint(
        "Unsupported type (${value.runtimeType}) "
            "for TimeOfDay conversion - $value "
            "[${getTrace()}] [Parser.toTime]",
      );

      return null;
    } catch (e) {
      debugPrint(
        "Error parsing TimeOfDay - $value | $e "
            "[${getTrace()}] [Parser.toTime]",
      );
      return null;
    }
  }

  static TimeOfDay _toLocalTime(DateTime dt) {
    final local = dt.toLocal();

    return TimeOfDay(
      hour: local.hour,
      minute: local.minute,
    );
  }

  static bool _isValidTime(int hour, int minute) {
    return hour >= 0 &&
        hour <= 23 &&
        minute >= 0 &&
        minute <= 59;
  }

  /// Converts [value] to a Color.
  /// Supports [Color], [int], [num], and [String] (hex, 0x, #, rgb/rgba).
  /// Returns the converted Color, or null if conversion fails.
  static Color? toColor(dynamic value) {
    if (value == null) return null;

    if (value is Color) {
      return value;
    } else if (value is int) {
      return Color(value);
    } else if (value is num) {
      return Color(value.toInt());
    } else if (value is String) {
      final color = value.toColor();
      if (color == null && value.isNotEmpty) {
        debugPrint(
          "Can't parse Color from String - '$value'. [${getTrace()}] [Parser.toColor]",
        );
      }
      return color;
    } else {
      debugPrint(
        "Unsupported type (${value.runtimeType}) for conversion to Color from value - $value. [${getTrace()}] [Parser.toColor]",
      );
      return null;
    }
  }
}

extension ParserExtension on dynamic {
  /// Safely converts this value to double
  double? tryParseDouble() => Parser.toDouble(this);

  /// Safely converts this value to int
  int? tryParseInt() => Parser.toInt(this);

  /// Safely converts this value to String
  String? tryParseStr() => Parser.toStr(this);

  /// Safely converts this value to bool
  bool? tryParseBool() => Parser.toBool(this);

  /// Safely converts this value to `List<T>`
  List<T>? tryParseList<T>() => Parser.toList<T>(this);

  /// Safely converts this value to Map
  Map? tryParseMap() => Parser.toMap(this);
}