
import 'package:flutter/material.dart';
import 'ai_logic.dart';
import 'widgets.dart';
import 'dart:math';

class GamePage extends StatefulWidget {
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {

  int playerHP = 100;
  int enemyHP = 100;
  int level = 1;
  String message = "Fight Started!";

  void playerAttack() {

    int damage = Random().nextInt(20) + 10;
    damage = AILogic.defend(damage);

    setState(() {
      enemyHP -= damage;
      AILogic.learn(damage);
      message = "You hit $damage damage";
    });

    check();
    Future.delayed(Duration(milliseconds: 800), enemyTurn);
  }

  void enemyTurn() {
    if (enemyHP <= 0) return;

    int damage = AILogic.enemyAttack();

    setState(() {
      playerHP -= damage;
      message = "AI hit $damage damage\n${AILogic.getAIMessage()}";
    });

    check();
  }

  void check() {
    if (enemyHP <= 0) {
      setState(() {
        message = "Level $level Cleared!";
        level++;
        enemyHP = 100 + level * 10;
        playerHP = min(100, playerHP + 20);
      });
    }

    if (playerHP <= 0) {
      setState(() {
        message = "You Lost! Restarting...";
        playerHP = 100;
        enemyHP = 100;
        level = 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("AI Battle Arena")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("LEVEL $level",
                style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold)),

            SizedBox(height: 20),

            healthBar("Player", playerHP, Colors.green),
            SizedBox(height: 20),
            healthBar("AI Enemy", enemyHP, Colors.red),

            SizedBox(height: 20),

            Text(message,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16)),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: playerAttack,
              child: Text("Attack"),
            )
          ],
        ),
      ),
    );
  }
}
