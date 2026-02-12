enum TurnPhase {
  player,
  enemy,
}

class TurnManager {
  TurnPhase currentPhase = TurnPhase.player;

  bool get isPlayerTurn => currentPhase == TurnPhase.player;

  void endPlayerTurn() {
    currentPhase = TurnPhase.enemy;
  }

  void endEnemyTurn() {
    currentPhase = TurnPhase.player;
  }

  void reset() {
    currentPhase = TurnPhase.player;
  }
}