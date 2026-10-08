import 'dart:math';

extension NumFormatting on num {
  bool get isZero => this == 0;
  bool get isNotZero => this != 0;
}

extension DoubleFormatting on double {
  String get toK {
    if (this >= 1000 || this <= -1000) {
      return "${(this / 1000).toStringAsFixed(this % 1000 == 0 ? 0 : 1)}k";
    }
    return toStringAsFixed(this == toInt() ? 0 : 1);
  }

  double get toDegree => this * pi / 180;

  bool get isZero => this == 0;
  bool get isNotZero => this != 0;
}

extension IntFormatting on int {
  String get toK {
    if (this >= 1000 || this <= -1000) {
      return "${(this / 1000).toStringAsFixed(this % 1000 == 0 ? 0 : 1)}k";
    }
    return toStringAsFixed(this == toInt() ? 0 : 1);
  }

  bool get isZero => this == 0;
  bool get isNotZero => this != 0;
  bool get isEven => this % 2 == 0;
  double get degree => this * pi / 180;
}

extension NumberFormatting on num {
  num clampInteger({num start = 0, num? end}) {
    if (this < start) return start;
    if (end != null && this > end) return end;
    return this;
  }

  /// Formats the number up to [maxDecimals] decimal places, trimming trailing zeros.
  String toPrecisionString([int maxDecimals = 2]) {
    if (isNaN || isInfinite) return '0';
    if (this % 1 == 0) return toInt().toString();
    String formatted = toStringAsFixed(maxDecimals);
    if (formatted.contains('.')) {
      formatted = formatted.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    }
    return formatted;
  }

  /// Formats number cleanly without unnecessary decimal zeroes
  String get withoutTrailingZeros {
    if (isNaN || isInfinite) return '';
    if (this % 1 == 0) return toInt().toString();
    return toString();
  }
}

extension NullableNumberFormatting on num? {
  String toPrecisionString([int maxDecimals = 2, String defaultValue = '0']) {
    if (this == null || this!.isNaN || this!.isInfinite) return defaultValue;
    if (this! % 1 == 0) return this!.toInt().toString();
    String formatted = this!.toStringAsFixed(maxDecimals);
    if (formatted.contains('.')) {
      formatted = formatted.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    }
    return formatted;
  }

  String get withoutTrailingZeros {
    if (this == null || this!.isNaN || this!.isInfinite) return '';
    if (this! % 1 == 0) return this!.toInt().toString();
    return this!.toString();
  }
}

extension NumberCommonChecks on num {
  bool get isZero => this == 0;
  bool get isOne => this == 1;
  bool get isTrue => this == 1;
  bool get isFirst => this == 1;
  bool get isSecond => this == 2;
}

extension IntExtension on int {
  int clampInteger({int start = 0, int? end}) {
    if (this < start) return start;
    if (end != null && this > end) return end;
    return this;
  }
}

extension ApiStatusCodeExtension on int {
  /// 2xx - Any success response
  bool get isSuccess => this >= 200 && this < 300;

  /// 2xx – Success specifics
  bool get isOk => this == 200;
  bool get isCreated => this == 201;
  bool get isAccepted => this == 202;
  bool get isNoContent => this == 204;
  bool get isPartialContent => this == 206;

  /// 4xx Client errors
  bool get isClientError => this >= 400 && this < 500;
  bool get isBadRequest => this == 400;
  bool get isUnauthorized => this == 401;
  bool get isForbidden => this == 403;
  bool get isNotFound => this == 404;
  bool get isConflict => this == 409;
  bool get isValidationError => this == 422;

  /// 5xx Server errors
  bool get isServerError => this >= 500 && this < 600;
  bool get isInternalServerError => this == 500;
  bool get isServiceUnavailable => this == 503;

  /// Network / timeout
  bool get isTimeout => this == 408;
  bool get isGatewayTimeout => this == 504;
}

/// Extension on int (bytes) to convert to KB, MB, GB, or friendly string
extension FileSizeExtension on int {
  double toKB() => this / 1024;
  double toMB() => this / (1024 * 1024);
  double toGB() => this / (1024 * 1024 * 1024);

  String getSizeFromBytes() {
    if (this < 1024) {
      return '$this B';
    } else if (this < 1024 * 1024) {
      return '${toKB().toStringAsFixed(1)} KB';
    } else if (this < 1024 * 1024 * 1024) {
      return '${toMB().toStringAsFixed(1)} MB';
    } else {
      return '${toGB().toStringAsFixed(2)} GB';
    }
  }
}
