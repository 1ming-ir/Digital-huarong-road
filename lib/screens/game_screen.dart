import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/puzzle_model.dart';
import '../widgets/puzzle_board.dart';
import '../widgets/game_stats.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  late PuzzleModel puzzle;
  int bestMoves = 0;
  int bestTime = 0;
  bool isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  Future<void> _initGame() async {
    await _loadBestScores();
    puzzle = PuzzleModel.shuffled(size: 4);
    setState(() {
      isInitialized = true;
    });
  }

  Future<void> _loadBestScores() async {
    // Using in-memory storage for simplicity
    // In a real app, you would use shared_preferences or another storage solution
    setState(() {
      bestMoves = 0;
      bestTime = 0;
    });
  }

  Future<void> _saveBestScores() async {
    // Using in-memory storage for simplicity
    // Best scores will reset when app is closed
  }

  void _onTileTap(int index) {
    if (puzzle.isCompleted) return;

    setState(() {
      final moved = puzzle.moveTile(index);
      if (moved && puzzle.isCompleted) {
        _handleGameCompleted();
      }
    });
  }

  void _handleGameCompleted() {
    final moves = puzzle.moves;
    final time = puzzle.getElapsedSeconds();

    bool newRecord = false;
    if (bestMoves == 0 || moves < bestMoves) {
      bestMoves = moves;
      newRecord = true;
    }
    if (bestTime == 0 || time < bestTime) {
      bestTime = time;
      newRecord = true;
    }

    if (newRecord) {
      _saveBestScores();
    }

    _showCompletionDialog(newRecord);
  }

  void _showCompletionDialog(bool newRecord) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.emoji_events, color: Colors.amber, size: 32),
            const SizedBox(width: 12),
            Text(newRecord ? '🎉 新纪录！' : '✅ 恭喜完成！'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('移动次数: ${puzzle.moves}'),
            Text('用时: ${puzzle.getElapsedSeconds()} 秒'),
            if (newRecord) ...[
              const SizedBox(height: 12),
              const Text(
                '恭喜打破记录！',
                style: TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('继续查看'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              _startNewGame();
            },
            child: const Text('再来一局'),
          ),
        ],
      ),
    );
  }

  void _startNewGame() {
    setState(() {
      puzzle = PuzzleModel.shuffled(size: 4);
    });
  }

  void _showDifficultyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('选择难度'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDifficultyOption('简单 (3×3)', 3),
            _buildDifficultyOption('普通 (4×4)', 4),
            _buildDifficultyOption('困难 (5×5)', 5),
            _buildDifficultyOption('专家 (6×6)', 6),
          ],
        ),
      ),
    );
  }

  Widget _buildDifficultyOption(String label, int size) {
    return ListTile(
      title: Text(label),
      leading: Radio<int>(
        value: size,
        groupValue: puzzle.size,
        onChanged: (value) {
          Navigator.pop(context);
          setState(() {
            puzzle = PuzzleModel.shuffled(size: size);
          });
        },
      ),
      onTap: () {
        Navigator.pop(context);
        setState(() {
          puzzle = PuzzleModel.shuffled(size: size);
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!isInitialized) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primaryContainer,
              Theme.of(context).colorScheme.secondaryContainer,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 标题栏
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '数字华容道',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.settings),
                      onPressed: _showDifficultyDialog,
                      tooltip: '难度设置',
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.3, end: 0),

              // 游戏统计
              GameStats(
                moves: puzzle.moves,
                seconds: puzzle.getElapsedSeconds(),
                bestMoves: bestMoves,
                bestTime: bestTime,
              )
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 600.ms)
                  .slideY(begin: -0.3, end: 0),

              const Spacer(),

              // 拼图板
              PuzzleBoard(
                puzzle: puzzle,
                onTileTap: _onTileTap,
              )
                  .animate()
                  .fadeIn(delay: 400.ms, duration: 600.ms)
                  .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),

              const Spacer(),

              // 按钮区域
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildActionButton(
                      context,
                      icon: Icons.refresh,
                      label: '新游戏',
                      onPressed: _startNewGame,
                    ),
                    _buildActionButton(
                      context,
                      icon: Icons.lightbulb_outline,
                      label: '提示',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('点击空白位置旁边的数字即可移动！'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(delay: 600.ms, duration: 600.ms)
                  .slideY(begin: 0.3, end: 0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

