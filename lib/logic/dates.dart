DateTime dateOnly(DateTime value) => DateTime(value.year, value.month, value.day);

int calendarDaysBetween(DateTime start, DateTime end) {
  return dateOnly(end).difference(dateOnly(start)).inDays;
}

int inclusiveDaysBetween(DateTime start, DateTime end) {
  return calendarDaysBetween(start, end).abs() + 1;
}
