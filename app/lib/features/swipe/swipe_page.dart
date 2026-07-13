import 'package:flutter/material.dart';

import '../../core/widgets/food_card.dart';
import '../../core/widgets/swipe_card.dart';

class SwipePage extends StatelessWidget {
  const SwipePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F4F4),
      appBar: AppBar(
        title: const Text("SwipeBite"),
        centerTitle: true,
      ),
      body: Center(
        child: SwipeCard(
          child: FoodCard(
            image:
                'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=900',
            name: 'Smash Burger',
            description:
                'Double beef patty, melted cheddar, crispy onions and our signature Swipe Sauce.',
            rating: 4.8,
            deliveryTime: '15 min',
            price: '\$\$',
          ),
        ),
      ),
    );
  }
}