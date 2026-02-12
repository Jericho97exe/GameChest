import 'package:flutter/material.dart';
import '../models/direction.dart';

class TurnHud extends StatelessWidget {
  final bool isPlayerTurn;
  final bool canShoot;
  final int reloadTurns;
  final Function(Direction) onShootDir;
  final Function(Direction) onPreviewDir;

  const TurnHud({
    super.key,
    required this.isPlayerTurn,
    required this.canShoot,
    required this.reloadTurns,
    required this.onShootDir,
    required this.onPreviewDir,
  });

  Widget _buildDirButton(Direction dir, String label) {
    return GestureDetector(
      onLongPress: () => onPreviewDir(dir), // 👈 Preview
      child: ElevatedButton(
        onPressed: canShoot ? () => onShootDir(dir) : null, // 👈 Shoot
        child: Text(label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),

        /// 🔹 Turno actual
        Text(
          isPlayerTurn ? "TU TURNO" : "TURNO ENEMIGO",
          style: const TextStyle(fontSize: 18),
        ),

        const SizedBox(height: 8),

        /// 🔹 Recarga
        if (!canShoot)
          Text(
            "Recargando: $reloadTurns",
            style: const TextStyle(color: Colors.red),
          ),

        const SizedBox(height: 12),

        /// 🔹 Botones direccionales estilo pad
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDirButton(Direction.upLeft, "↖"),
                _buildDirButton(Direction.up, "↑"),
                _buildDirButton(Direction.upRight, "↗"),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDirButton(Direction.left, "←"),
                const SizedBox(width: 20),
                _buildDirButton(Direction.right, "→"),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDirButton(Direction.downLeft, "↙"),
                _buildDirButton(Direction.down, "↓"),
                _buildDirButton(Direction.downRight, "↘"),
              ],
            ),
          ],
        ),

        const SizedBox(height: 10),
      ],
    );
  }
}