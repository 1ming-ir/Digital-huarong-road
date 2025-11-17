import 'package:flutter/material.dart';

class PuzzleTile extends StatefulWidget {
  final int value;
  final double size;
  final bool canMove;
  final bool isCompleted;
  final VoidCallback onTap;

  const PuzzleTile({
    super.key,
    required this.value,
    required this.size,
    required this.canMove,
    required this.isCompleted,
    required this.onTap,
  });

  @override
  State<PuzzleTile> createState() => _PuzzleTileState();
}

class _PuzzleTileState extends State<PuzzleTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.canMove && !widget.isCompleted) {
      _controller.forward().then((_) {
        _controller.reverse();
        widget.onTap();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    Color tileColor;
    if (widget.isCompleted) {
      tileColor = Colors.green.shade400;
    } else if (widget.canMove) {
      tileColor = colorScheme.primaryContainer;
    } else {
      tileColor = colorScheme.surfaceVariant;
    }

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: tileColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: widget.canMove
                    ? colorScheme.primary.withOpacity(0.3)
                    : Colors.black.withOpacity(0.1),
                blurRadius: widget.canMove ? 8 : 4,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: widget.canMove
                  ? colorScheme.primary.withOpacity(0.5)
                  : Colors.transparent,
              width: 2,
            ),
          ),
          child: Center(
            child: Text(
              '${widget.value}',
              style: TextStyle(
                fontSize: widget.size * 0.4,
                fontWeight: FontWeight.bold,
                color: widget.isCompleted
                    ? Colors.white
                    : (widget.canMove
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

