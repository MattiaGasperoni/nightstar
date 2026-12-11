import 'package:flutter/material.dart';

import 'screens/main_screen.dart';
import 'theme/app_theme.dart';

void main() 
{
  runApp(const NightstarApp());
}

class NightstarApp extends StatelessWidget 
{
  const NightstarApp({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return MaterialApp(
      title: 'Nightstar',
      debugShowCheckedModeBanner: false, // Hide the debug bunner in the app.
      theme: AppTheme.dark,
      home: const MainScreen(),
    );
  }
}