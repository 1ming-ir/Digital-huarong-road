import 'dart:math';

class PuzzleGame {
  final int gridSize;
  late List<int> tiles;
  late int emptyIndex;
  int moveCount = 0;
  bool isGameWon = false;

  PuzzleGame(this.gridSize) {
    _initializeGame();
  }

  void _initializeGame() {
    // 创建已排序的数字列表，最后一个是空格（用0表示）
    tiles = List.generate(gridSize * gridSize - 1, (index) => index + 1);
    tiles.add(0);
    emptyIndex = tiles.length - 1;
    
    // 打乱拼图，确保可解
    _shufflePuzzle();
    moveCount = 0;
    isGameWon = false;
  }

  void _shufflePuzzle() {
    final random = Random();
    // 执行随机移动来打乱拼图，这样可以保证拼图是可解的
    final shuffleMoves = gridSize * gridSize * 50;
    
    for (int i = 0; i < shuffleMoves; i++) {
      final validMoves = getValidMoves();
      if (validMoves.isNotEmpty) {
        final randomMove = validMoves[random.nextInt(validMoves.length)];
        _swapTiles(randomMove, emptyIndex, countMove: false);
      }
    }
    
    // 如果打乱后恰好是已完成状态，再打乱一次
    if (_checkWin()) {
      _shufflePuzzle();
    }
  }

  List<int> getValidMoves() {
    final validMoves = <int>[];
    final row = emptyIndex ~/ gridSize;
    final col = emptyIndex % gridSize;

    // 上
    if (row > 0) validMoves.add(emptyIndex - gridSize);
    // 下
    if (row < gridSize - 1) validMoves.add(emptyIndex + gridSize);
    // 左
    if (col > 0) validMoves.add(emptyIndex - 1);
    // 右
    if (col < gridSize - 1) validMoves.add(emptyIndex + 1);

    return validMoves;
  }

  bool moveTile(int index) {
    if (!canMove(index)) return false;
    
    _swapTiles(index, emptyIndex);
    
    if (_checkWin()) {
      isGameWon = true;
    }
    
    return true;
  }

  bool canMove(int index) {
    final validMoves = getValidMoves();
    return validMoves.contains(index);
  }

  void _swapTiles(int index1, int index2, {bool countMove = true}) {
    final temp = tiles[index1];
    tiles[index1] = tiles[index2];
    tiles[index2] = temp;
    emptyIndex = index1;
    
    if (countMove) {
      moveCount++;
    }
  }

  bool _checkWin() {
    for (int i = 0; i < tiles.length - 1; i++) {
      if (tiles[i] != i + 1) return false;
    }
    return tiles[tiles.length - 1] == 0;
  }

  void reset() {
    _initializeGame();
  }

  int getTile(int index) {
    return tiles[index];
  }

  bool isEmpty(int index) {
    return tiles[index] == 0;
  }
}

