import 'package:flutter/material.dart';

Widget textButton(
  double width,
  double height,
  String text,
  Function() onPressed, {
  double fontSize = 20,
  Color color = Colors.deepPurple,
}) {
  return TextButton(
    onPressed: onPressed,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
      child: Center(child: Text(text, style: TextStyle(fontSize: fontSize, color: Colors.white))),
    ),
  );
}
