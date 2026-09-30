import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expense_simplified/core/constants/date_formats.dart';

extension DateTimeExtensions on DateTime {
  DateTime get date => DateTime(year, month, day);
  DateTime get time => DateTime(0, 0, 0, hour, minute, second);
  DateTime get withoutSeconds => copyWith(second: 0);

  /// Returns true if this date is today
  bool get isCurrentDay {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Returns true if this date is in the current month of the current year
  bool get isCurrentMonth {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }

  /// Returns true if this date is in the current year
  bool get isCurrentYear {
    final now = DateTime.now();
    return year == now.year;
  }

  /// Check if two dates are on the same calendar day
  bool hasSameDay(DateTime other) => year == other.year && month == other.month && day == other.day;

  /// Check if two dates are in the same month of the same year
  bool hasSameMonth(DateTime other) => year == other.year && month == other.month;

  /// Check if two dates are in the same year
  bool hasSameYear(DateTime other) => year == other.year;

  /// Returns the number of days in this date's month
  int get daysInMonth {
    final beginningNextMonth = (month < 12) ? DateTime(year, month + 1, 1) : DateTime(year + 1, 1, 1);
    return beginningNextMonth.subtract(const Duration(days: 1)).day;
  }

  DateTime get startOfMonth => copyWith(day: 1);
  DateTime get endOfMonth => copyWith(day: daysInMonth);

  /// format DateTime
  String format([String pattern = DateFormats.ddMMyyyy]) {
    return DateFormat(pattern).format(this);
  }

  /// Returns the very start of the day: 00:00:00.000
  DateTime get startOfDay => DateTime(year, month, day);

  /// Returns the very end of the day: 23:59:59.999
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);
  DateTime get previousMonth => DateTime(year, month - 1, day);
  DateTime get nextMonth => DateTime(year, month + 1, day);

  bool isSameOrAfter(DateTime other) => isAtSameMomentAs(other) || isAfter(other);
  bool isSameOrBefore(DateTime other) => isAtSameMomentAs(other) || isBefore(other);
}

extension DateTimeFormattingExtension on DateTime? {
  String? differenceInHHMM(DateTime? other) {
    if (this == null || other == null) return null;
    return this?.difference(other).inHHMM;
  }

  String? differenceInHHMMSS(DateTime? other) {
    if (this == null || other == null) return null;
    return this?.difference(other).inHHMMSS;
  }
}

extension DurationX on Duration? {
  String? get inHHMM {
    if (this == null) return null;
    final hours = this!.inHours;
    final minutes = this!.inMinutes % 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  String? get inHHMMSS {
    if (this == null) return null;
    final hours = this!.inHours;
    final minutes = this!.inMinutes % 60;
    final seconds = this!.inSeconds % 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s';
    }
    if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    }
    return '${seconds}s';
  }
}

extension DurationStringExtension on int? {
  String get minutesToDurationString {
    final int totalMinutes = this ?? 0;
    if (totalMinutes <= 0) return '';
    final int hours = totalMinutes ~/ 60;
    final int minutes = totalMinutes % 60;
    final StringBuffer buffer = StringBuffer();
    if (hours > 0) buffer.write('$hours ${hours == 1 ? 'hour' : 'hours'}');
    if (hours > 0 && minutes > 0) buffer.write(' ');
    if (minutes > 0) buffer.write('$minutes ${minutes == 1 ? 'minute' : 'minutes'}');
    return buffer.toString();
  }

  String get minutesToDurationStringCompact {
    final int totalMinutes = this ?? 0;
    if (totalMinutes <= 0) return '';
    final int hours = totalMinutes ~/ 60;
    final int minutes = totalMinutes % 60;
    final StringBuffer buffer = StringBuffer();
    if (hours > 0) buffer.write('$hours h');
    if (hours > 0 && minutes > 0) buffer.write(' ');
    if (minutes > 0) buffer.write('$minutes m');
    return buffer.toString();
  }
}

extension DateTimeDurationExtension on DateTime? {
  String get timeAgoDuration {
    if (this == null) return '';
    final diff = DateTime.now().difference(this!);
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final minutes = diff.inMinutes % 60;
    final seconds = diff.inSeconds % 60;

    if (days > 0) {
      if (hours == 0) return '${days}d';
      return '${days}d ${hours}h';
    }
    if (diff.inHours > 0) {
      if (minutes == 0) return '${diff.inHours}h';
      return '${diff.inHours}h ${minutes}m';
    }
    if (diff.inMinutes > 0) {
      if (seconds == 0) return '${diff.inMinutes}m';
      return '${diff.inMinutes}m ${seconds}s';
    }
    return '${diff.inSeconds}s';
  }

  String get dateTimeFormat {
    if (this == null) return '--';
    final now = DateTime.now();
    final date = this!;
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final targetDate = DateTime(date.year, date.month, date.day);
    final time = DateFormat('h:mm a').format(date);

    if (targetDate == today) return 'Today, $time';
    if (targetDate == yesterday) return 'Yesterday, $time';
    return DateFormat('dd MMM yyyy, h:mm a').format(date);
  }
}

/// Extension on [TimeOfDay]
extension TimeOfDayExtension on TimeOfDay {
  String get to24HourFormat =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}:00';

  String get toAmPmFormat {
    final hour = this.hour;
    final minute = this.minute;
    final amPm = hour < 12 ? 'AM' : 'PM';
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    return '$hour12:${minute.toString().padLeft(2, '0')} $amPm';
  }
}
