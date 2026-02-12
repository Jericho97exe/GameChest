import 'position.dart';

abstract class Enemy {
  Position position;

  Enemy(this.position);

  void takeTurn(Position kingPosition);
}
