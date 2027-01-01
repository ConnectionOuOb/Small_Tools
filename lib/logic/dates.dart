/// Calendar date at UTC midnight.
///
/// Local [DateTime] midnights are not always 24 hours apart. Across a DST
/// spring-forward, [Duration.inDays] truncates 47 hours to 1 day, so a
/// two-day span is under-counted. UTC dates stay 24 hours apart.
DateTime dateOnly(DateTime value) =>
    DateTime.utc(value.year, value.month, value.day);

/// Local calendar date at midnight, for date pickers and "today".
DateTime localDateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

/// Whole calendar days from [start] to [end]. Negative when [end] is earlier.
int calendarDaysBetween(DateTime start, DateTime end) {
  return dateOnly(end).difference(dateOnly(start)).inDays;
}

/// Inclusive day count, treating both endpoints as counted days.
///
/// Throws [ArgumentError] when [end] is before [start].
int inclusiveDaysBetween(DateTime start, DateTime end) {
  final days = calendarDaysBetween(start, end);
  if (days < 0) {
    throw ArgumentError('end must not be before start');
  }
  return days + 1;
}
