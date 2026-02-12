import '../models/enemy.dart';
import '../models/position.dart';

class PawnEnemy extends Enemy {
  PawnEnemy(Position position) : super(position);

  @override
  void takeTurn(Position kingPosition) {
    final dx = kingPosition.x - position.x;
    final dy = kingPosition.y - position.y;

    if (dx.abs() > dy.abs()) {
      position = Position(
        position.x + dx.sign,
        position.y,
      );
    } else {
      position = Position(
        position.x,
        position.y + dy.sign,
      );
    }
  }
}
