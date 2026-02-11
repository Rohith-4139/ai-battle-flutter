
import 'dart:math';

class AILogic {

  static int aggression = 5;
  static int defense = 5;
  static List<int> playerHistory = [];

  static void learn(int playerDamage) {
    playerHistory.add(playerDamage);

    if (playerHistory.length > 5) {
      playerHistory.removeAt(0);
    }

    int avg = playerHistory.reduce((a, b) => a + b) ~/ playerHistory.length;

    if (avg > 18) {
      aggression = min(10, aggression + 1);
      defense = min(10, defense + 1);
    } else {
      aggression = max(1, aggression - 1);
      defense = max(1, defense - 1);
    }
  }

  static int enemyAttack() {
    int base = Random().nextInt(10) + 5;
    return base + aggression;
  }

  static int defend(int playerDamage) {
    return max(5, playerDamage - defense);
  }

  static String getAIMessage() {
    if (aggression > 7) return "AI: Playing AGGRESSIVE";
    if (defense > 7) return "AI: Strong DEFENSE";
    return "AI: Balanced Strategy";
  }
}
