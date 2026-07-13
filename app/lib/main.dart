import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/welcome/welcome_page.dart';

void main() {
  runApp(const SwipeBiteApp());
}

class SwipeBiteApp extends StatelessWidget {
  const SwipeBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SwipeBite',
      theme: AppTheme.lightTheme,
      home: const WelcomePage(),
    );
  }
}