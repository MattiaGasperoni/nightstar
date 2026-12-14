import 'package:flutter/material.dart';

import '../models/event.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

/// La card che rappresenta un evento in un elenco.
class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.event,
    required this.onTap,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  final Event event;
  final VoidCallback onTap;

  /// True se l'evento è tra i preferiti (cuore pieno).
  final bool isFavorite;

  /// Chiamata quando si tocca il cuore. Se è null, il cuore non viene mostrato.
  final VoidCallback? onFavoriteTap;

  @override
  Widget build(BuildContext context) 
  {
    final textTheme = Theme.of(context).textTheme;

    final endHour   = event.endEventTime.hour;
    final endMinute = event.endEventTime.minute;

    // Formatta l'orario: "5" se i minuti sono 0, altrimenti "5:30" o "0:30"
    final timeStr = endMinute == 0
        ? '$endHour'
        : '$endHour:${endMinute.toString().padLeft(2, '0')}';

    // Aggiunge " am" solo se l'ora è compresa tra mezzanotte (0) e le 6 del mattino (6)
    final suffix = (endHour >= 0 && endHour <= 6) ? ' am' : '';

    final String endEventDate = '$timeStr$suffix';

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      // Il Material locale fa sì che il gradiente di Ink venga disegnato
      // dentro la card e non sullo sfondo dell'intera schermata.
      child: Material(
        color: Colors.transparent,
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppGradients.forVenue(event.venueType),
            borderRadius: BorderRadius.circular(20),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(20),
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
                        formatPrice(event.price),
                        style: textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Il cuore dei preferiti, solo se la schermata lo prevede.
                      if (onFavoriteTap != null) ...[
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: onFavoriteTap,
                          tooltip: isFavorite
                              ? 'Remove from favorites'
                              : 'Add to favorites',
                          padding: const EdgeInsets.all(4),
                          constraints: const BoxConstraints(),
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: onFavoriteTap == null ? 24 : 16),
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
                      const Icon(
                        Icons.schedule,
                        size: 16,
                        color: Colors.white70,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${formatDate(event.startEventTime)} - $endEventDate',
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}