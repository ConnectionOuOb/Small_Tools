import 'package:flutter_test/flutter_test.dart';
import 'package:small_tools/logic/dates.dart';

void main() {
  test('calendar day helpers ignore time of day', () {
    final start = DateTime(2024, 1, 1, 23, 30);
    final end = DateTime(2024, 1, 3, 1, 0);
    expect(calendarDaysBetween(start, end), 2);
    expect(inclusiveDaysBetween(start, end), 3);
  });

  test('same calendar day is zero elapsed days and one inclusive day', () {
    final morning = DateTime(2024, 6, 15, 0, 1);
    final evening = DateTime(2024, 6, 15, 23, 59);
    expect(calendarDaysBetween(morning, evening), 0);
    expect(inclusiveDaysBetween(morning, evening), 1);
  });

  test('leap day is counted and non-leap February is not', () {
    expect(
      calendarDaysBetween(DateTime(2024, 2, 28), DateTime(2024, 3, 1)),
      2,
    );
    expect(
      calendarDaysBetween(DateTime(2023, 2, 28), DateTime(2023, 3, 1)),
      1,
    );
    expect(
      calendarDaysBetween(DateTime(2024, 2, 29), DateTime(2024, 3, 1)),
      1,
    );
    expect(
      inclusiveDaysBetween(DateTime(2024, 2, 28), DateTime(2024, 3, 1)),
      3,
    );
  });

  test('century leap-year rules stay on the calendar', () {
    expect(
      calendarDaysBetween(DateTime(1900, 2, 28), DateTime(1900, 3, 1)),
      1,
    );
    expect(
      calendarDaysBetween(DateTime(2000, 2, 28), DateTime(2000, 3, 1)),
      2,
    );
  });

  test('year boundary counts one elapsed day', () {
    expect(
      calendarDaysBetween(DateTime(2023, 12, 31), DateTime(2024, 1, 1)),
      1,
    );
    expect(
      inclusiveDaysBetween(DateTime(2023, 12, 31), DateTime(2024, 1, 1)),
      2,
    );
  });

  test('UTC calendar math stays correct across US DST spring-forward', () {
    // America/New_York 2024-03-10 spring-forward: local midnight span is 47h.
    expect(
      calendarDaysBetween(DateTime(2024, 3, 9), DateTime(2024, 3, 11)),
      2,
    );
    expect(
      calendarDaysBetween(DateTime(2024, 3, 10), DateTime(2024, 3, 11)),
      1,
    );
    expect(
      inclusiveDaysBetween(DateTime(2024, 3, 9), DateTime(2024, 3, 11)),
      3,
    );
  });

  test('UTC calendar math stays correct across US DST fall-back', () {
    expect(
      calendarDaysBetween(DateTime(2024, 11, 2), DateTime(2024, 11, 4)),
      2,
    );
    expect(
      calendarDaysBetween(DateTime(2024, 11, 3), DateTime(2024, 11, 4)),
      1,
    );
  });

  test('local DateTime.inDays under-counts a DST spring-forward span', () {
    final localDays =
        DateTime(2024, 3, 11).difference(DateTime(2024, 3, 9)).inDays;
    final utcDays = calendarDaysBetween(
      DateTime(2024, 3, 9),
      DateTime(2024, 3, 11),
    );
    expect(utcDays, 2);
    // When the process timezone observes the 2024 US spring-forward, local
    // inDays is 1. Other zones still match the UTC calendar count of 2.
    expect(localDays == 1 || localDays == 2, isTrue);
    if (DateTime(2024, 3, 9).timeZoneOffset !=
        DateTime(2024, 3, 11).timeZoneOffset) {
      expect(localDays, 1);
    }
  });

  test('inverted ranges stay negative for elapsed days', () {
    expect(
      calendarDaysBetween(DateTime(2024, 5, 10), DateTime(2024, 5, 1)),
      -9,
    );
    expect(
      () => inclusiveDaysBetween(DateTime(2024, 5, 10), DateTime(2024, 5, 1)),
      throwsArgumentError,
    );
  });
}
