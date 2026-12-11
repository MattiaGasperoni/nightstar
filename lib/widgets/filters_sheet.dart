import 'package:flutter/material.dart';

import '../models/event.dart';

/// Prezzo massimo dello slider. Quando il cursore destro è qui,
/// il prezzo non ha limite superiore.
const double maxFilterPrice = 50;

/// Il pannello dal basso per filtrare per tipologia di locale e prezzo.
class FiltersSheet extends StatefulWidget {
  const FiltersSheet({
    super.key,
    required this.initialType,
    required this.initialPriceRange,
    required this.onApply,
  });

  final VenueType? initialType;
  final RangeValues initialPriceRange;
  final void Function(VenueType? type, RangeValues priceRange) onApply;

  @override
  State<FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends State<FiltersSheet> {
  // Le scelte fatte nel pannello, applicate solo con "Mostra risultati".
  late VenueType? _type;
  late RangeValues _priceRange;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
    _priceRange = widget.initialPriceRange;
  }

  /// Il testo sotto "Prezzo", ad esempio "€ 5 – € 20" oppure "€ 15 – € 30+".
  String get _priceLabel {
    final start = _priceRange.start.round();
    final end = _priceRange.end.round();
    final suffix = _priceRange.end >= maxFilterPrice ? '+' : '';
    return '€ $start – € $end$suffix';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titolo e pulsante per azzerare.
            Row(
              children: [
                Text('Filtri', style: textTheme.titleLarge),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _type = null;
                      _priceRange = const RangeValues(0, maxFilterPrice);
                    });
                  },
                  child: const Text('Azzera'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Tipologia di locale.
            Text('Tipologia di locale', style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Tutti'),
                  showCheckmark: false,
                  selected: _type == null,
                  onSelected: (_) {
                    setState(() {
                      _type = null;
                    });
                  },
                ),
                for (final type in VenueType.values)
                  ChoiceChip(
                    label: Text(type.label),
                    showCheckmark: false,
                    selected: _type == type,
                    onSelected: (_) {
                      setState(() {
                        _type = type;
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 24),

            // Prezzo.
            Row(
              children: [
                Text('Prezzo', style: textTheme.titleMedium),
                const Spacer(),
                Text(_priceLabel, style: textTheme.bodyLarge),
              ],
            ),
            RangeSlider(
              values: _priceRange,
              min: 0,
              max: maxFilterPrice,
              divisions: 6,
              onChanged: (range) {
                setState(() {
                  _priceRange = range;
                });
              },
            ),
            const SizedBox(height: 16),

            // Applica.
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  widget.onApply(_type, _priceRange);
                  Navigator.pop(context);
                },
                child: const Text('Mostra risultati'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}