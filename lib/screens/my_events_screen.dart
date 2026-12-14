import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../models/app_user.dart';
import '../theme/app_theme.dart';
import '../widgets/event_card.dart';
import 'event_detail_screen.dart';

// The "My events" tab: the events created by the signed in venue manager
class MyEventsScreen extends StatelessWidget
{
  const MyEventsScreen({super.key, required this.user});

  // The signed in venue manager
  final AppUser user;

  @override
  Widget build(BuildContext context)
  {
    // Only the events created by this user
    final myEvents = sampleEvents
        .where((event) => event.ownerId == user.id)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('My events')),
      body: myEvents.isEmpty
          ? _buildEmptyState()
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: myEvents.length,
                  itemBuilder: (context, index)
                  {
                    final event = myEvents[index];

                    // No heart here: a manager does not save his own events
                    return EventCard(
                      event: event,
                      onTap: ()
                      {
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

  /// The message shown when the manager has not created any event yet
  Widget _buildEmptyState()
  {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.orange.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.celebration_outlined,
                size: 48,
                color: AppColors.orange,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'No events yet',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'The events you create will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}