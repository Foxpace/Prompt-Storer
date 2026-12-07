import 'package:intl/intl.dart';
import 'package:prompt_storer/src/support/records.dart';
import 'package:test/test.dart';

void main() {
  test('Given timestamps with offsets or epoch values, when normalized, then valid values use UTC with six fractional digits', () {
    // Given
    const timestamp = '2026-12-06T14:30:00.123456+01:00';

    // When
    final utc = timestamp.utcTimestamp;

    // Then
    expect(utc, '2026-12-06T13:30:00.123456Z');
    expect(1765000000.utcTimestamp, '2025-12-06T05:46:40.000000Z');
    expect(1765000000001.utcTimestamp, '2025-12-06T05:46:40.001000Z');
    expect('invalid date'.utcTimestamp, isNull);
  });

  test('Given dates with signed years under an Arabic locale, when formatted, then output is locale independent', () {
    // Given
    final dates = [
      DateTime.utc(2026, 12, 6, 9, 8, 7, 6, 5),
      DateTime.utc(-1),
      DateTime.utc(10000),
    ];

    // When
    final formatted = Intl.withLocale(
      'ar',
      () => dates.map((date) => date.toUtcTimestamp()).toList(),
    );

    // Then
    expect(formatted, [
      '2026-12-06T09:08:07.006005Z',
      '-0001-01-01T00:00:00.000000Z',
      '+010000-01-01T00:00:00.000000Z',
    ]);
  });
}
