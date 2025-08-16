class Cell {
  final int id;         // Stable id = index in grid
  int value;            // 0 == empty
  bool matched;         // true => dull (faded) but visible

  Cell({
    required this.id,
    required this.value,
    this.matched = false,
  });

  Cell copy() => Cell(id: id, value: value, matched: matched);
}
