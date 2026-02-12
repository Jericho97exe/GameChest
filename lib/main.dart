import 'package:flutter/material.dart';
import 'game/game_page.dart';

void main() {
  runApp(const MyGameApp());
}

class MyGameApp extends StatelessWidget {
  const MyGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shotgun King Lite',
      theme: ThemeData.dark(),
      home: const GamePage(),
    );
  }
}