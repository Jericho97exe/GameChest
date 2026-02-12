import 'package:flutter/material.dart';

class TileWidget extends StatelessWidget {
  final int x;
  final int y;
  final bool hasKing;
  final bool hasEnemy;
  final bool isShotTile;
  final bool isDangerTile;
  final VoidCallback onTap;

  const TileWidget({
    super.key,
    required this.x,
    required this.y,
    required this.hasKing,
    required this.hasEnemy,
    required this.isShotTile,
    required this.isDangerTile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkTile = (x + y) % 2 == 0;
    Color tileColor = isDarkTile ? Colors.grey[800]! : Colors.grey[600]!;

    Widget? piece;
    if (hasKing) {
      piece = const Text(
        "♔",
        style: TextStyle(fontSize: 28, color: Colors.blueAccent),
      );
    } else if (hasEnemy) {
      piece = const Text(
        "♜",
        style: TextStyle(fontSize: 28, color: Colors.redAccent),
      );
    }

    if (isShotTile) {
      tileColor = Colors.yellowAccent;
    }

    if (isDangerTile && !isShotTile) {
      tileColor = Colors.orange.withOpacity(0.6);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: tileColor,
          border: Border.all(color: Colors.black),
        ),
        child: Center(child: piece),
      ),
    );
  }
}