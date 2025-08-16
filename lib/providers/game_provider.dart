import 'dart:async';
import 'package:flutter/material.dart';
import '../models/cell_model.dart';
import '../models/level_model.dart';
import '../services/game_service.dart';

class GameProvider extends ChangeNotifier {
  final GameService _svc = GameService();

  // Levels: increasing maxValue, fewer empty rows + more allowed AddRow
  final List<Level> _levels = const [
    Level(number: 1, gridRows: 8, gridCols: 6, maxValue: 9,  maxAddRows: 3, initialFilled: 3),
    Level(number: 2, gridRows: 8, gridCols: 6, maxValue: 12, maxAddRows: 3, initialFilled: 4),
    Level(number: 3, gridRows: 8, gridCols: 6, maxValue: 15, maxAddRows: 2, initialFilled: 4),
  ];

  int _levelIndex = 0;
  late Level _level;
  late List<Cell> _cells;

  // UI/interaction state
  int? _selectedId;
  int _timeLeft = 120;
  Timer? _timer;

  // Visual feedback bookkeeping
  final Set<int> _shakeIds = {}; // invalid pair -> shake briefly
  final Set<int> _pulseIds = {}; // valid pair -> pulse briefly
  int _addsUsed = 0;

  GameProvider() {
    _startLevel(0);
  }

  // GETTERS
  List<Cell> get cells => _cells;
  Level get currentLevel => _level;
  int get timeLeft => _timeLeft;
  int? get selectedId => _selectedId;
  int get levelNumber => _level.number;
  int get addsLeft => currentLevel.maxAddRows - _addsUsed;
  bool isShaking(int id) => _shakeIds.contains(id);
  bool isPulsing(int id) => _pulseIds.contains(id);

  // CORE FLOW
  void _startLevel(int idx) {
    _levelIndex = idx;
    _level = _levels[_levelIndex];
    _cells = _svc.generateGrid(_level);
    _selectedId = null;
    _addsUsed = 0;
    _timeLeft = 120;
    _startTimer();
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      _timeLeft--;
      if (_timeLeft <= 0) {
        t.cancel();
        _nextLevel(); // time-up -> move on
      }
      notifyListeners();
    });
  }

  void _finishLevelEarlyIfAllMatched() {
    // Level completion condition (optional): if all non-zero numbers are matched.
    final unmatched = _cells.where((c) => c.value != 0 && !c.matched).length;
    if (unmatched == 0) {
      _nextLevel();
    }
  }

  void _nextLevel() {
    _timer?.cancel();
    if (_levelIndex < _levels.length - 1) {
      _startLevel(_levelIndex + 1);
    } else {
      // Game over – just stop timer. You can add a dialog on the screen widget.
      notifyListeners();
    }
  }

  // INTERACTION
  void tapCell(Cell cell) {
    if (cell.value == 0) return;

    if (_selectedId == null) {
      _selectedId = cell.id;
      notifyListeners();
      return;
    }

    final a = _cells[_selectedId!];
    final b = _cells[cell.id];

    if (_svc.isMatch(a, b)) {
      a.matched = true;
      b.matched = true;

      // Visual pulse for both
      _pulseIds.addAll([a.id, b.id]);
      Future.delayed(const Duration(milliseconds: 250), () {
        _pulseIds.removeAll([a.id, b.id]);
        notifyListeners();
      });

      _selectedId = null;
      notifyListeners();
      _finishLevelEarlyIfAllMatched();
    } else {
      // Invalid -> shake + quick red flash
      _shakeIds.addAll([a.id, b.id]);
      notifyListeners();
      Future.delayed(const Duration(milliseconds: 300), () {
        _shakeIds.removeAll([a.id, b.id]);
        notifyListeners();
      });
      _selectedId = null;
    }
  }

  // Add Row: fill the next empty row; limited per level
  void addRow() {
    if (_addsUsed >= currentLevel.maxAddRows) return;
    final changed = _svc.fillNextEmptyRow(_cells, _level);
    if (changed) {
      _addsUsed++;
      notifyListeners();
    }
  }

  // Utilities for UI
  bool isSelected(int id) => _selectedId == id;

  // Optional manual next-level (could be wired to a button if needed)
  void forceNextLevel() => _nextLevel();

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
