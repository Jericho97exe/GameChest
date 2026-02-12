import '../models/position.dart';
import '../logic/turn_manager.dart';
import '../models/direction.dart';
import '../models/enemy.dart';
import '../enemies/pawn_enemy.dart';
import '../enemies/rook_enemy.dart';

class GameState {
  Position kingPosition = const Position(4, 7);
  final TurnManager turnManager = TurnManager();
  List<Position> animatedShotPath = [];
  bool isAnimatingShot = false;
  Direction? lastDirection;
  int reloadTurns = 0;
  bool gameOver = false;

  final List<Enemy> enemies = [
    PawnEnemy(const Position(3, 0)),
    PawnEnemy(const Position(5, 0)),
    RookEnemy(const Position(0, 3)),
    RookEnemy(const Position(7, 3), isBoss: true),
  ];

  bool isKingAt(int x, int y) =>
      kingPosition.x == x && kingPosition.y == y;

  Enemy? enemyAt(int x, int y) {
    for (final e in enemies) {
      if (e.position.x == x && e.position.y == y) return e;
    }
    return null;
  }
  
  bool isValidMove(Position newPos) {
    if (!turnManager.isPlayerTurn || gameOver) return false;

    final dx = newPos.x - kingPosition.x;
    final dy = newPos.y - kingPosition.y;

    if (dx.abs() > 1 || dy.abs() > 1 || (dx == 0 && dy == 0)) return false;

    if (enemyAt(newPos.x, newPos.y) != null) return false;

    return newPos.x >= 0 &&
        newPos.x < 8 &&
        newPos.y >= 0 &&
        newPos.y < 8;
  }

  bool isTileThreatened(Position pos) {
    for (final e in enemies) {
      if (e is RookEnemy) {
        if (e.isThreatening(pos, enemies)) return true;
      }
    }
    return false;
  }

  bool isInCheck() {
    for (final e in enemies) {
      if (e is RookEnemy) {
        if (e.isThreatening(kingPosition, enemies)) return true;
      }
    }
    return false;
  }
  bool victory = false;

  void moveKing(Position newPos) {
    kingPosition = newPos;
    previewShotPath.clear();
    endPlayerTurn();
  }

  bool get canShoot =>
      turnManager.isPlayerTurn && reloadTurns == 0;

  Future<void> shootInDirectionAnimated(Direction dir) async {
    if (!canShoot) return;

    lastDirection = dir;
    previewShotPath.clear();
    animatedShotPath.clear();
    isAnimatingShot = true;

    final path = getShotPath();

    for (final pos in path) {
      animatedShotPath = [pos];
      await Future.delayed(const Duration(milliseconds: 60));

      final enemy = enemyAt(pos.x, pos.y);
      if (enemy != null) {
        if (enemy is RookEnemy && enemy.isBoss) {
          enemy.hp--;
          if (enemy.hp <= 0) {
            enemies.remove(enemy);
            victory = true;
          }
        } else {
          enemies.remove(enemy);
        }
        break;
      }
    }

    animatedShotPath.clear();
    isAnimatingShot = false;

    reloadTurns = 1;
    endPlayerTurn();
  }

  

  void shoot() {
    if (!canShoot) return;

    final path = getShotPath();
    for (final pos in path) {
      final enemy = enemyAt(pos.x, pos.y);
      if (enemy != null) {
        enemies.remove(enemy);
        if (enemy is RookEnemy && enemy.isBoss) {
          victory = true;
        }
        break;
      }
    }

    reloadTurns = 1;
    endPlayerTurn();
  }

  List<Position> previewShotPath = [];
  
  void previewShot(Direction dir) {
    if (!canShoot) return;

    lastDirection = dir;
    previewShotPath = getShotPath();
    print('Preview: $dir');
    print(previewShotPath);
  }

  List<Position> getShotPath() {
    final List<Position> path = [];
    if (lastDirection == null) return path;

    int x = kingPosition.x;
    int y = kingPosition.y;

    while (true) {
      switch (lastDirection!) {
        case Direction.up:
          y--;
          break;
        case Direction.down:
          y++;
          break;
        case Direction.left:
          x--;
          break;
        case Direction.right:
          x++;
          break;
        case Direction.upLeft:
          x--;
          y--;
          break;
        case Direction.upRight:
          x++;
          y--;
          break;
        case Direction.downLeft:
          x--;
          y++;
          break;
        case Direction.downRight:
          x++;
          y++;
          break;
      }

      if (x < 0 || x >= 8 || y < 0 || y >= 8) break;
      path.add(Position(x, y));
    }

    return path;
  }

  void resolveEnemyTurn() {
    if (gameOver || turnManager.isPlayerTurn) return;

    for (final enemy in enemies) {
      enemy.takeTurn(kingPosition);

      if (enemy.position == kingPosition) {
        gameOver = true;
        return;
      }
    }

    if (isInCheck()) {
      gameOver = true;
      return;
    }

    if (reloadTurns > 0) reloadTurns--;
    turnManager.endEnemyTurn();
  }

  void endPlayerTurn() {
    turnManager.endPlayerTurn();
  }

  void resetGame() {
    kingPosition = const Position(4, 7);

    enemies.clear();
    enemies.addAll([
      PawnEnemy(const Position(3, 0)),
      PawnEnemy(const Position(5, 0)),
      RookEnemy(const Position(0, 3)),
      RookEnemy(const Position(7, 3), isBoss: true),
    ]);

    gameOver = false;
    victory = false;
    reloadTurns = 0;
    lastDirection = null;

    turnManager.reset();
    previewShotPath.clear();
  }
}
