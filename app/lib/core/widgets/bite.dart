import 'package:flutter/material.dart';

enum BiteMood {
  chef,
  happy,
  thinking,
  celebrating,
  hungry,
}

class Bite extends StatelessWidget {
  final BiteMood mood;
  final double size;

  const Bite({
    super.key,
    this.mood = BiteMood.chef,
    this.size = 120,
  });

  String _emoji() {
    switch (mood) {
      case BiteMood.chef:
        return "👨‍🍳";
      case BiteMood.happy:
        return "😄";
      case BiteMood.thinking:
        return "🤔";
      case BiteMood.celebrating:
        return "🥳";
      case BiteMood.hungry:
        return "😋";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _emoji(),
      style: TextStyle(fontSize: size),
    );
  }
}