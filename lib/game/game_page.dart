import 'package:flutter/material.dart';
import 'package:game/models/direction.dart';
import '../ui/board_widget.dart';
import '../ui/hud.dart';
import 'game_state.dart';
import '../models/position.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final GameState gameState = GameState();

  void onTileTapped(int x, int y) {
  if (gameState.gameOver) return;

  final newPos = Position(x, y);

  if (gameState.isValidMove(newPos)) {
    setState(() {
      gameState.moveKing(newPos);
    });
    _resolveEnemyTurn();
  }
}

  void onShoot() {
    if (!gameState.canShoot) return;

    setState(() {
      gameState.shoot();
    });
    _resolveEnemyTurn();
  }

  void _resolveEnemyTurn() async {
    await Future.delayed(const Duration(milliseconds: 400));
    setState(() {
      gameState.resolveEnemyTurn();
    });
  }

  void onShootDir(Direction dir) async {
    await gameState.shootInDirectionAnimated(dir);
    setState(() {});
    _resolveEnemyTurn();
  }

  void onPreviewDir(Direction dir) {
    setState(() {
      gameState.previewShot(dir);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (gameState.victory) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('YOU WIN 🎉', style: TextStyle(fontSize: 32)),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    gameState.resetGame();
                    gameState.victory = false;
                  });
                },
                child: const Text('Jugar de nuevo'),
              ),
            ],
          ),
        ),
      );
    }
    if (gameState.gameOver) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('GAME OVER', style: TextStyle(fontSize: 32)),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    gameState.resetGame();
                  });
                },
                child: const Text('Reiniciar'),
              ),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Shotgun King Lite')),
      body: Column(
        children: [
          TurnHud(
            isPlayerTurn: gameState.turnManager.isPlayerTurn,
            canShoot: gameState.canShoot,
            reloadTurns: gameState.reloadTurns,
            //onShoot: onShoot,
            onShootDir: onShootDir,
            onPreviewDir: onPreviewDir,
          ),
          Expanded(
            child: Center(
              child: BoardWidget(
                gameState: gameState,
                onTileTapped: onTileTapped,
              ),
            ),
          ),
        ],
      ),
    );
  }
}