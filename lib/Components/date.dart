import 'package:flutter/material.dart';

import '../logic/dates.dart';

Future<DateTime?> pickDate(
  BuildContext context, {
  required DateTime initial,
  required DateTime first,
  required DateTime last,
}) {
  final firstDay = localDateOnly(first);
  final lastDay = localDateOnly(last);
  var initialDay = localDateOnly(initial);
  if (initialDay.isBefore(firstDay)) {
    initialDay = firstDay;
  } else if (initialDay.isAfter(lastDay)) {
    initialDay = lastDay;
  }
  return showDatePicker(
    context: context,
    initialDate: initialDay,
    firstDate: firstDay,
    lastDate: lastDay,
  );
}
