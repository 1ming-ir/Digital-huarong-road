import 'dart:math';

class PuzzleModel {
  final int size;
  List<int> tiles;
  int moves;
  int emptyIndex;
  DateTime? startTime;
  bool isCompleted;

  PuzzleModel({
    this.size = 4,
    List<int>? initialTiles,
    this.moves = 0,
  })  : tiles = initialTiles ?? List.generate(size * size, (i) => i),
        emptyIndex = (initialTiles ?? List.generate(size * size, (i) => i))
            .indexOf(0),
        isCompleted = false;

  /// 创建一个新的打乱的拼图
  factory PuzzleModel.shuffled({int size = 4}) {
    final puzzle = PuzzleModel(size: size);
    puzzle.shuffle();
    return puzzle;
  }

  /// 打乱拼图
  void shuffle() {
    final random = Random();
    
    // 执行随机移动来打乱拼图（确保可解）
    for (int i = 0; i < size * size * 20; i++) {
      final validMoves = getValidMoves();
      if (validMoves.isNotEmpty) {
        final randomMove = validMoves[random.nextInt(validMoves.length)];
        moveTile(randomMove, countMove: false);
      }
    }
    
    moves = 0;
    startTime = DateTime.now();
    isCompleted = false;
  }

  /// 获取所有可以移动的方块索引
  List<int> getValidMoves() {
    final validMoves = <int>[];
    final row = emptyIndex ~/ size;
    final col = emptyIndex % size;

    // 上
    if (row > 0) validMoves.add(emptyIndex - size);
    // 下
    if (row < size - 1) validMoves.add(emptyIndex + size);
    // 左
    if (col > 0) validMoves.add(emptyIndex - 1);
    // 右
    if (col < size - 1) validMoves.add(emptyIndex + 1);

    return validMoves;
  }

  /// 移动方块
  bool moveTile(int index, {bool countMove = true}) {
    if (!canMoveTile(index)) return false;

    // 交换方块
    tiles[emptyIndex] = tiles[index];
    tiles[index] = 0;
    emptyIndex = index;

    if (countMove) {
      moves++;
      if (startTime == null) {
        startTime = DateTime.now();
      }
    }

    // 检查是否完成
    if (isPuzzleCompleted()) {
      isCompleted = true;
    }

    return true;
  }

  /// 检查方块是否可以移动
  bool canMoveTile(int index) {
    return getValidMoves().contains(index);
  }

  /// 检查拼图是否完成
  bool isPuzzleCompleted() {
    for (int i = 0; i < tiles.length - 1; i++) {
      if (tiles[i] != i + 1) return false;
    }
    return tiles[tiles.length - 1] == 0;
  }

  /// 获取经过的时间（秒）
  int getElapsedSeconds() {
    if (startTime == null) return 0;
    return DateTime.now().difference(startTime!).inSeconds;
  }

  /// 获取方块的位置
  Position getTilePosition(int index) {
    return Position(row: index ~/ size, col: index % size);
  }

  /// 重置拼图
  void reset() {
    tiles = List.generate(size * size, (i) => i);
    emptyIndex = 0;
    moves = 0;
    startTime = null;
    isCompleted = false;
  }

  /// 复制当前状态
  PuzzleModel copy() {
    return PuzzleModel(
      size: size,
      initialTiles: List.from(tiles),
      moves: moves,
    )
      ..startTime = startTime
      ..isCompleted = isCompleted
      ..emptyIndex = emptyIndex;
  }
}

class Position {
  final int row;
  final int col;

  Position({required this.row, required this.col});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Position &&
          runtimeType == other.runtimeType &&
          row == other.row &&
          col == other.col;

  @override
  int get hashCode => row.hashCode ^ col.hashCode;
}

