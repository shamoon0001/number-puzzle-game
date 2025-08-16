import 'dart:math';
import '../models/cell_model.dart';
import '../models/level_model.dart';

class GameService {
  final Random _rng = Random();

  /// Create a flat list [rows * cols] with only [initialFilled] top rows having numbers.
  List<Cell> generateGrid(Level level) {
    final cells = <Cell>[];
    final total = level.totalCells;
    final fillCells = level.gridCols * level.initialFilled;

    for (int i = 0; i < total; i++) {
      if (i < fillCells) {
        cells.add(Cell(
          id: i,
          value: _rng.nextInt(level.maxValue) + 1, // 1..maxValue
        ));
      } else {
        cells.add(Cell(id: i, value: 0)); // empty
      }
    }
    return cells;
  }

  bool isMatch(Cell a, Cell b) {
    if (a.id == b.id) return false;
    if (a.matched || b.matched) return false;
    if (a.value == 0 || b.value == 0) return false;
    return (a.value == b.value) || (a.value + b.value == 10);
  }

  /// Fill the next empty row (from top to bottom) with random values.
  /// Returns true if a row was filled, false if none available.
  bool fillNextEmptyRow(List<Cell> cells, Level level) {
    // Find first row that is completely empty (all zeros)
    for (int r = 0; r < level.gridRows; r++) {
      final start = r * level.gridCols;
      final end = start + level.gridCols;
      final row = cells.sublist(start, end);
      final allEmpty = row.every((c) => c.value == 0);
      if (allEmpty) {
        for (int i = start; i < end; i++) {
          cells[i].value = _rng.nextInt(level.maxValue) + 1;
        }
        return true;
      }
    }
    return false;
  }
}
