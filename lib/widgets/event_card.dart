import 'package:flutter/material.dart';

import '../models/event.dart';

/// La card che rappresenta un evento in un elenco.
class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: _gradientFor(event.venueType),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                event.venueType.label.toUpperCase(),
                style: textTheme.labelMedium?.copyWith(
                  color: Colors.white70,
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(),
              Text(
                event.price == 0
                    ? 'Gratis'
                    : '€ ${event.price.toStringAsFixed(0)}',
                style: textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            event.title,
            style: textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${event.venueName} · ${event.city}',
            style: textTheme.bodyMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.schedule, size: 16, color: Colors.white70),
              const SizedBox(width: 6),
              Text(
                _formatDate(event.dateTime),
                style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Ogni tipo di locale ha il suo gradiente.
LinearGradient _gradientFor(VenueType type) {
  final colors = switch (type) {
    VenueType.club => [const Color(0xFF7C3AED), const Color(0xFFE11D83)],
    VenueType.pub => [const Color(0xFF0E7490), const Color(0xFFDB2777)],
    VenueType.cocktailBar => [const Color(0xFF4338CA), const Color(0xFF06B6D4)],
  };

  return LinearGradient(
    colors: colors,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

/// Trasforma una data in un testo come "18 dic · 23:30".
String _formatDate(DateTime date) {
  const months = [
    'gen', 'feb', 'mar', 'apr', 'mag', 'giu',
    'lug', 'ago', 'set', 'ott', 'nov', 'dic',
  ];
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '${date.day} ${months[date.month - 1]} · $hour:$minute';
}