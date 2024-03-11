import '../Components/date.dart';
import '../Components/button.dart';
import 'package:flutter/material.dart';

class DayCounter extends StatefulWidget {
  const DayCounter({super.key});

  @override
  State<DayCounter> createState() => _DayCounterState();
}

class _DayCounterState extends State<DayCounter> {
  DateTime from = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Expanded(
          flex: 1,
          child: Text(
            'Day Counter',
            style: TextStyle(fontSize: 20),
          ),
        ),
        Expanded(
          flex: 9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              textButton(
                150,
                50,
                'Start day',
                () {
                  from = pickDate(context, DateTime.now(), DateTime(2020), DateTime(2022));
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
