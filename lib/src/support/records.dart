import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:intl/intl.dart';

typedef Json = Map<String, Object?>;

extension JsonValue on Object? {
  Json get objectOrEmpty => switch (this) {
    final Map map => map.cast<String, Object?>(),
    _ => {},
  };

  List<Object?> get listOrEmpty => switch (this) {
    final List list => list.cast<Object?>(),
    _ => [],
  };

  int? get intOrNull => switch (this) {
    final int integer => integer,
    _ => null,
  };

  num? get numOrNull => switch (this) {
    final num number => number,
    _ => null,
  };

  String? get nonEmptyString => switch (this) {
    final String value when value.isNotEmpty => value,
    _ => null,
  };

  String? shortLine([int limit = 512]) {
    final text = nonEmptyString;
    if (text == null) {
      return null;
    }
    final line = text.trim().split(RegExp(r'[\r\n]')).first;
    if (line.isEmpty) {
      return null;
    }
    return line.length > limit ? '${line.substring(0, limit)}…' : line;
  }

  String? get utcTimestamp {
    final date = switch (this) {
      final DateTime value => value,
      final String value => DateTime.tryParse(value),
      final int epochValue => epochValue.providerEpochDate,
      _ => null,
    };
    return date?.toUtcTimestamp();
  }
}

extension JsonRecord on Json {
  /// Removes null-valued fields in place and returns this record.
  Json removeNullValues() => this..removeWhere((_, value) => value == null);
}

extension UtcTimestamp on DateTime {
  static final _standardFormat = DateFormat(
    "yyyy-MM-dd'T'HH:mm:ss.SSS",
    'en_US',
  );
  static final _expandedYearFormat = DateFormat(
    "yyyyyy-MM-dd'T'HH:mm:ss.SSS",
    'en_US',
  );

  /// Keep timezone-free CLI date and time options on the UTC clock.
  DateTime interpretAsUtc() {
    if (isUtc) {
      return this;
    }
    return DateTime.utc(
      year,
      month,
      day,
      hour,
      minute,
      second,
      millisecond,
      microsecond,
    );
  }

  /// Uses fixed microsecond precision so archived timestamps sort as strings.
  String toUtcTimestamp() {
    final utcDateTime = toUtc();
    final expandedYear = utcDateTime.year.abs() > 9999;
    final format = expandedYear ? _expandedYearFormat : _standardFormat;
    final sign = switch (utcDateTime.year) {
      < 0 => '-',
      > 9999 => '+',
      _ => '',
    };
    // DateFormat renders milliseconds. Append the remaining three digits.
    final microseconds = utcDateTime.microsecond.toString().padLeft(3, '0');
    return '$sign${format.format(utcDateTime)}${microseconds}Z';
  }
}

extension ArchiveTimestampOrdering on String? {
  String? earliestWith(String? other) {
    final timestamp = this;
    if (timestamp == null || other == null) {
      return timestamp ?? other;
    }
    return timestamp.compareTo(other) < 0 ? timestamp : other;
  }

  String? latestWith(String? other) {
    final timestamp = this;
    if (timestamp == null || other == null) {
      return timestamp ?? other;
    }
    return timestamp.compareTo(other) > 0 ? timestamp : other;
  }
}

extension JsonFingerprint on Object {
  String get jsonFingerprint => utf8.encode(jsonEncode(this)).sha256Hex;
}

extension Sha256Bytes on List<int> {
  String get sha256Hex => sha256.convert(this).toString();
}

extension _ProviderEpoch on int {
  DateTime? get providerEpochDate {
    // Dart accepts dates within 100 million days of the Unix epoch.
    const maxEpochMilliseconds = 8640000000000000;
    final isSupportedEpoch = this > 0 && this <= maxEpochMilliseconds;
    if (!isSupportedEpoch) {
      return null;
    }
    // Local provider records use both ten-digit seconds and milliseconds.
    const firstElevenDigitEpoch = 10000000000;
    final milliseconds = this < firstElevenDigitEpoch ? this * 1000 : this;
    return DateTime.fromMillisecondsSinceEpoch(milliseconds, isUtc: true);
  }
}
