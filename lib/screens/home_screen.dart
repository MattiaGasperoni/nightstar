import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../models/event.dart';
import '../widgets/event_card.dart';
import '../widgets/filters_sheet.dart';
import 'event_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  // null significa "nessun filtro" (tutta Italia, tutti i locali).
  String? _selectedCity;
  VenueType? _selectedType;
  RangeValues _priceRange = const RangeValues(0, maxFilterPrice);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Le città presenti negli eventi, in ordine alfabetico.
  List<String> get _cities {
    final cities = sampleEvents.map((event) => event.city).toSet().toList();
    cities.sort();
    return cities;
  }

  /// Quanti filtri del pannello sono attivi (tipologia e prezzo).
  int get _activeFiltersCount {
    var count = 0;
    if (_selectedType != null) count++;
    if (_priceRange.start > 0 || _priceRange.end < maxFilterPrice) count++;
    return count;
  }

  /// Gli eventi che rispettano ricerca e filtri.
  List<Event> get _filteredEvents {
    final query = _query.trim().toLowerCase();

    return sampleEvents.where((event) {
      final matchesText =
          event.title.toLowerCase().contains(query) ||
          event.venueName.toLowerCase().contains(query) ||
          event.city.toLowerCase().contains(query);
      final matchesCity = _selectedCity == null || event.city == _selectedCity;
      final matchesType =
          _selectedType == null || event.venueType == _selectedType;
      // Se il cursore destro è al massimo, non c'è un limite superiore.
      final matchesPrice =
          event.price >= _priceRange.start &&
          (_priceRange.end >= maxFilterPrice || event.price <= _priceRange.end);

      return matchesText && matchesCity && matchesType && matchesPrice;
    }).toList();
  }

  /// Apre l'elenco delle città.
  void _pickCity() {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              _cityTile(sheetContext, null),
              for (final city in _cities) _cityTile(sheetContext, city),
            ],
          ),
        );
      },
    );
  }

  /// Una riga dell'elenco città. Con city == null significa "Tutta l'Italia".
  Widget _cityTile(BuildContext sheetContext, String? city) {
    return ListTile(
      title: Text(city ?? "Tutta l'Italia"),
      trailing: _selectedCity == city ? const Icon(Icons.check) : null,
      onTap: () {
        setState(() {
          _selectedCity = city;
        });
        Navigator.pop(sheetContext);
      },
    );
  }

  /// Apre il pannello dei filtri.
  void _openFilters() {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return FiltersSheet(
          initialType: _selectedType,
          initialPriceRange: _priceRange,
          onApply: (type, priceRange) {
            setState(() {
              _selectedType = type;
              _priceRange = priceRange;
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final events = _filteredEvents;

    return Scaffold(
      appBar: AppBar(title: const Text('nightstar')),
      body: Center(
        // Su schermi larghi (web) il contenuto non si allarga troppo.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            children: [
              // La barra di ricerca.
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _query = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Cerca per evento, locale o città',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _query = '';
                              });
                            },
                          ),
                    filled: true,
                    fillColor: colors.surface,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: colors.outline),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: colors.primary),
                    ),
                  ),
                ),
              ),

              // La città in cui cerchiamo (di default tutta Italia).
              Align(
                alignment: Alignment.centerLeft,
                child: InkWell(
                  onTap: _pickCity,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.place_outlined, color: colors.secondary),
                        const SizedBox(width: 8),
                        Text(
                          _selectedCity ?? "Tutta l'Italia",
                          style: textTheme.titleSmall,
                        ),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ),
              ),

              // Il bottone dei filtri e il numero di risultati.
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(
                  children: [
                    FilledButton.icon(
                      onPressed: _openFilters,
                      icon: const Icon(Icons.tune),
                      label: Text(
                        _activeFiltersCount == 0
                            ? 'Filtri'
                            : 'Filtri ($_activeFiltersCount)',
                      ),
                    ),
                    const Spacer(),
                    Text(
                      events.length == 1 ? '1 evento' : '${events.length} eventi',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),

              // La lista dei risultati, oppure un messaggio se è vuota.
              Expanded(
                child: events.isEmpty
                    ? const Center(child: Text('Nessun evento trovato.'))
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                        itemCount: events.length,
                        itemBuilder: (context, index) {
                          final event = events[index];
                          return EventCard(
                            event: event,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      EventDetailScreen(event: event),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}