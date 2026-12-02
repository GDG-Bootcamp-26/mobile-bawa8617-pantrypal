import 'package:flutter/material.dart';
import 'navigation_bar.dart';

void main() {
  runApp(const PantryPalApp());
}

class PantryPalApp extends StatelessWidget {
  const PantryPalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PantryPal',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFFDF5),
        fontFamily: 'SF Pro Display',
      ),
      home: const MainNavigationScreen(), 
    );
  }
}
