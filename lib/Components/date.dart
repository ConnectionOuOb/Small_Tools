import 'package:flutter/material.dart';

Future<DateTime?> pickDate(
  BuildContext context, {
  required DateTime initial,
  required DateTime first,
  required DateTime last,
}) {
  final clampedInitial = initial.isBefore(first)
      ? first
      : (initial.isAfter(last) ? last : initial);
  return showDatePicker(
    context: context,
    initialDate: clampedInitial,
    firstDate: first,
    lastDate: last,
  );
}
