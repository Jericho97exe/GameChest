import '../models/enemy.dart';
import '../models/position.dart';

class RookEnemy extends Enemy {
  int hp = 2;
  final bool isBoss;

  RookEnemy(Position pos, {this.isBoss = false}) : super(pos);

  @override
  void takeTurn(Position kingPosition) {
    if (position.x == kingPosition.x ||
        position.y == kingPosition.y) {
      return;
    }

    if ((kingPosition.x - position.x).abs() >
        (kingPosition.y - position.y).abs()) {
      position = Position(
        position.x + (kingPosition.x - position.x).sign,
        position.y,
      );
    } else {
      position = Position(
        position.x,
        position.y + (kingPosition.y - position.y).sign,
      );
    }
  }

  bool isThreatening(Position kingPosition, List<Enemy> allEnemies) {
    if (position.x == kingPosition.x) {
      final minY = position.y < kingPosition.y ? position.y : kingPosition.y;
      final maxY = position.y > kingPosition.y ? position.y : kingPosition.y;
      // sin bloqueos simples (no usamos muros aún)
      return true;
    }
    if (position.y == kingPosition.y) {
      final minX = position.x < kingPosition.x ? position.x : kingPosition.x;
      final maxX = position.x > kingPosition.x ? position.x : kingPosition.x;
      return true;
    }
    return false;
  }
}