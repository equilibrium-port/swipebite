import 'dart:math';

import 'package:flutter/material.dart';

class SwipeCard extends StatefulWidget {
  final Widget child;

  const SwipeCard({
    super.key,
    required this.child,
  });

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard>
    with SingleTickerProviderStateMixin {
  Offset position = Offset.zero;

  @override
  Widget build(BuildContext context) {
    final angle = position.dx * pi / 1800;

    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          position += details.delta;
        });
      },
      onPanEnd: (_) {
        setState(() {
          position = Offset.zero;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..translate(position.dx, position.dy)
          ..rotateZ(angle),
        child: widget.child,
      ),
    );
  }
}