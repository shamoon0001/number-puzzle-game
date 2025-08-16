import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import 'grid_cell.dart';

class GameGrid extends StatelessWidget {
  const GameGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, game, _) {
        return GridView.builder(
          padding: const EdgeInsets.all(8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: game.currentLevel.gridCols,
            childAspectRatio: 1,
          ),
          itemCount: game.cells.length,
          itemBuilder: (context, i) {
            final cell = game.cells[i];
            return GridCell(
              cell: cell,
              selected: game.isSelected(cell.id),
              shaking: game.isShaking(cell.id),
              pulsing: game.isPulsing(cell.id),
              onTap: () => game.tapCell(cell),
            );
          },
        );
      },
    );
  }
}
