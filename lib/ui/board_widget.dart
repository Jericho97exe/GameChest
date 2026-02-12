import 'package:flutter/material.dart';
//import 'package:game/enemies/rook_enemy.dart';
import '../game/game_state.dart';
import '../models/position.dart';
import 'tile_widget.dart';

class BoardWidget extends StatelessWidget {
  final GameState gameState;
  final Function(int, int) onTileTapped;

  const BoardWidget({
    super.key,
    required this.gameState,
    required this.onTileTapped,
  });

  static const int boardSize = 8;

  @override
  Widget build(BuildContext context) {
    final shotPath = gameState.isAnimatingShot
      ? gameState.animatedShotPath
      : gameState.previewShotPath;

    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: boardSize,
        ),
        itemCount: boardSize * boardSize,
        itemBuilder: (context, index) {
          final x = index % boardSize;
          final y = index ~/ boardSize;

          final isShotTile = shotPath.any(
            (p) => p.x == x && p.y == y,
          );

          final enemy = gameState.enemyAt(x, y);
          final danger = gameState.isTileThreatened(
            Position(x, y),
          );

          return TileWidget(
            x: x,
            y: y,
            hasKing: gameState.isKingAt(x, y),
            hasEnemy: enemy != null,
            isShotTile: isShotTile,
            isDangerTile: danger,
            onTap: () => onTileTapped(x, y),
          );
        },
      ),
    );
  }
}