import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../widgets/event_card.dart';
import 'event_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('nightstar')),
      body: Center(
        // Su schermi larghi (web) la lista non si allarga troppo.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sampleEvents.length,
            itemBuilder: (context, index) {
              final event = sampleEvents[index];
              return EventCard(
                event: event,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EventDetailScreen(event: event),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}