import 'package:flutter/material.dart';

import '../models/event.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

/// La schermata con tutti i dati di un evento.
class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({
    super.key,
    required this.event,
    this.isFavorite = false,
    this.onToggleFavorite,
  });

  final Event event;

  /// Se l'evento è tra i preferiti nel momento in cui si apre la schermata.
  final bool isFavorite;

  /// Aggiunge o toglie l'evento dai preferiti (lista condivisa in MainScreen).
  /// Se è null, il cuore non viene mostrato.
  final VoidCallback? onToggleFavorite;

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  // Copia locale: questa schermata sta sopra MainScreen e non si
  // ridisegna quando cambia la lista condivisa, quindi tiene il proprio stato.
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final event     = widget.event;
    final colors    = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        actions: [
          if (widget.onToggleFavorite != null)
            IconButton(
              tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
              icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
              color: _isFavorite ? colors.primary : null,
              onPressed: () {
                widget.onToggleFavorite?.call();
                setState(() {
                  _isFavorite = !_isFavorite;
                });
              },
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Intestazione colorata con tipo di locale e titolo.
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: AppGradients.forVenue(event.venueType),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.venueType.label.toUpperCase(),
                      style: textTheme.labelMedium?.copyWith(
                        color: Colors.white70,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Text(
                      event.title,
                      style: textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Le informazioni principali.
              _InfoRow(
                icon: Icons.place_outlined,
                text: '${event.venueName} · ${event.city}',
              ),
              _InfoRow(
                icon: Icons.schedule,
                text: '${formatDate(event.startEventTime)} - ${formatDate(event.endEventTime)}',
              ),
              _InfoRow(
                icon: Icons.confirmation_number_outlined,
                text: formatPrice(event.price),
              ),
              const SizedBox(height: 16),

              // La descrizione.
              Text('Description', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(
                event.description,
                style: textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Una riga con un'icona e un testo.
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: colors.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}