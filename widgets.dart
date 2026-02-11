
import 'package:flutter/material.dart';

Widget healthBar(String name, int value, Color color) {
  return Column(
    children: [
      Text(name, style: TextStyle(fontSize: 18)),
      SizedBox(height: 5),
      Container(
        width: 200,
        height: 20,
        child: LinearProgressIndicator(
          value: value / 100,
          color: color,
          backgroundColor: Colors.grey[300],
        ),
      ),
      Text("$value HP"),
    ],
  );
}
