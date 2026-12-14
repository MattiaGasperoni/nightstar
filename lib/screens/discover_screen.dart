import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../models/event.dart';
import '../widgets/event_card.dart';
import '../widgets/filters_sheet.dart';
import 'event_detail_screen.dart';

class DiscoverScreen extends StatefulWidget 
{
  const DiscoverScreen({
    super.key,
    required this.favoriteIds,
    this.onToggleFavorite,
  });

  // The ids of the favorite events and the function to add/remove one.
  // Both come from MainScreen, which owns the shared favorites list.
  // If onToggleFavorite is null (venue managers), the hearts are hidden.
  final Set<String> favoriteIds;
  final ValueChanged<Event>? onToggleFavorite;

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> 
{
  final _searchController = TextEditingController();
  
  // The current search query entered by the user
  String _query = '';

  // if is null, it means "all cities"
  String?     _selectedCity;

  // if is null, it means "all types"
  VenueType?  _selectedType;

  // The current price range selected by the user (0 to maxFilterPrice)
  RangeValues _priceRange = const RangeValues(0, maxFilterPrice);

  @override
  void dispose() 
  {
    _searchController.dispose();
    super.dispose();
  }

  /// The cities available in the sample events, sorted alphabetically
  List<String> get _cities 
  {
    final cities = sampleEvents.map((event) => event.city).toSet().toList();
    cities.sort();
    return cities;
  }

  /// Returns the number of active filters in the filter panel (type and price)
  int get _activeFiltersCount 
  {
    var count = 0;

    if (_selectedType != null) 
    {
      count++;
    }
    if (_priceRange.start > 0 || _priceRange.end < maxFilterPrice) 
    {
      count++;
    }

    return count;
  }

  /// Returns the events that match the search and filters
  List<Event> get _filteredEvents 
  {
    final query = _query.trim().toLowerCase();

    return sampleEvents.where((event) 
    {
      // Check if the event matches the search query (title, venue name, or city)
      final matchesText =
          event.title.toLowerCase().contains(query) ||
          event.venueName.toLowerCase().contains(query) ||
          event.city.toLowerCase().contains(query);

      // Check if the event matches the selected city (or all cities if null)
      final matchesCity = _selectedCity == null || event.city == _selectedCity;

      // Check if the event matches the selected type
      final matchesType = _selectedType == null || event.venueType == _selectedType;

      // If the right cursor is at the maximum, there is no upper limit
      final matchesPrice = event.price >= _priceRange.start &&
          (_priceRange.end >= maxFilterPrice || event.price <= _priceRange.end);

      return matchesText && matchesCity && matchesType && matchesPrice;
    }).toList();
  }

  /// Opens a bottom sheet to select a city for filtering 
  void _pickCity() 
  {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) 
      {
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

  /// A tile for each city in the list. With city == null it means "All of Italy"
  Widget _cityTile(BuildContext sheetContext, String? city) {
    return ListTile(
      title: Text(city ?? "All of Italy"),
      trailing: _selectedCity == city ? const Icon(Icons.check) : null,
      onTap: () {
        setState(() {
          _selectedCity = city;
        });
        Navigator.pop(sheetContext);
      },
    );
  }

  /// Opens the filters panel
  void _openFilters() 
  {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) 
      {
        return FiltersSheet(
          initialType: _selectedType,
          initialPriceRange: _priceRange,
          onApply: (type, priceRange) 
          {
            setState(() 
            {
              _selectedType = type;
              _priceRange   = priceRange;
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) 
  {
    final colors    = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final events    = _filteredEvents;

    return Scaffold(
      appBar: AppBar(title: const Text('nightstar')),
      body: Center(
        // The ConstrainedBox limits the width of the content to 700 pixels, so that on large screens it doesn't stretch too much.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            children: 
            [
              // The search bar at the top of the screen
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) 
                  {
                    setState(() 
                    {
                      _query = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search for events, venues, or cities',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () 
                            {
                              _searchController.clear();
                              setState(() 
                              {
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

              // The city in which we are searching (by default all of Italy).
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
                          _selectedCity ?? "All of Italy",
                          style: textTheme.titleSmall,
                        ),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ),
              ),

              // The filter button and the number of results.
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(
                  children: [
                    FilledButton.icon(
                      onPressed: _openFilters,
                      icon: const Icon(Icons.tune),
                      label: Text(
                        _activeFiltersCount == 0
                            ? 'Filters'
                            : 'Filters ($_activeFiltersCount)',
                      ),
                    ),
                    const Spacer(),
                    Text(
                      events.length == 1 ? '1 event' : '${events.length} events',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              
              // A divider between the filters and the list of results
              const Divider(),

              // The list of results, or a message if it is empty.
              Expanded(
                child: events.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Center(
                              child: Text(
                                _query.isEmpty
                                    ? 'No events found.\nTry changing the filters.'
                                    : 'No events found for "$_query".\nTry changing the search or filters.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: colors.onSurfaceVariant,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          

                            const SizedBox(height: 12),
                            Icon(
                              Icons.search_off_rounded,
                              size: 48,
                              color: colors.onSurfaceVariant,
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                        itemCount: events.length,
                        itemBuilder: (context, index) 
                        {
                          final event = events[index];

                          // null when the hearts must be hidden
                          final toggleFavorite = widget.onToggleFavorite;

                          return EventCard(
                            event: event,
                            isFavorite: widget.favoriteIds.contains(event.id),
                            onFavoriteTap: toggleFavorite == null
                                ? null
                                : () => toggleFavorite(event),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EventDetailScreen(
                                    event: event,
                                    isFavorite: widget.favoriteIds.contains(
                                      event.id,
                                    ),
                                    onToggleFavorite: toggleFavorite == null
                                        ? null
                                        : () => toggleFavorite(event),
                                  ),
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