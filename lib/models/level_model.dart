class Level {
  final int number;
  final int gridRows;
  final int gridCols;
  final int maxValue;
  final int maxAddRows;     // how many times user can add rows
  final int initialFilled;  // rows initially filled (3 or 4 normally)

  const Level({
    required this.number,
    required this.gridRows,
    required this.gridCols,
    required this.maxValue,
    required this.maxAddRows,
    required this.initialFilled,
  });

  int get totalCells => gridRows * gridCols;
}
