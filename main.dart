
import 'package:flutter/material.dart';
import 'game_page.dart';

void main() {
  runApp(AIGame());
}

class AIGame extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "AI Battle",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: GamePage(),
    );
  }
}
