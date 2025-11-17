import 'package:flutter/material.dart';
import '../models/puzzle_model.dart';
import 'puzzle_tile.dart';

class PuzzleBoard extends StatelessWidget {
  final PuzzleModel puzzle;
  final Function(int) onTileTap;

  const PuzzleBoard({
    super.key,
    required this.puzzle,
    required this.onTileTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final boardSize = screenWidth * 0.9;
    final tileSize = (boardSize - (puzzle.size + 1) * 8) / puzzle.size;

    return Container(
      width: boardSize,
      height: boardSize,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: puzzle.size,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: puzzle.size * puzzle.size,
        itemBuilder: (context, index) {
          final tileValue = puzzle.tiles[index];
          final canMove = puzzle.canMoveTile(index);

          if (tileValue == 0) {
            return const SizedBox.shrink();
          }

          return PuzzleTile(
            value: tileValue,
            size: tileSize,
            canMove: canMove,
            isCompleted: puzzle.isCompleted,
            onTap: () => onTileTap(index),
          );
        },
      ),
    );
  }
}

