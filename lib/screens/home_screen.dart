import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget 
{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) 
  {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('nightstar')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: 
          [
            Icon(Icons.nightlife, size: 64, color: colors.primary),
            const SizedBox(height: 16),
            const Text('Gli eventi della notte arriveranno qui.'),
          ],
        ),
      ),
    );
  }
}