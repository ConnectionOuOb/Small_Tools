import 'package:flutter/material.dart';

pickDate(BuildContext context, DateTime initial, DateTime start, DateTime end) async {
  DateTime pickDate = await showDatePicker(
        context: context,
        initialDate: initial,
        firstDate: start,
        lastDate: end,
      ) ??
      initial;
  return pickDate;
}
