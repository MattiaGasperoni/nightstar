import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const NightstarApp());
}

class NightstarApp extends StatelessWidget {
  const NightstarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'nightstar',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}