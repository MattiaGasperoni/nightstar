import '../models/event.dart';

/// Eventi di esempio, usati finché non avremo un database.
final List<Event> sampleEvents = [
  Event(
    id: '1',
    title: 'Notte Neon',
    venueName: 'Club Aurora',
    city: 'Roma',
    venueType: VenueType.club,
    dateTime: DateTime(2026, 12, 18, 23, 30),
    description:
        'La serata più luminosa dell\'inverno: luci al neon, '
        'DJ resident e ospite internazionale fino alle 5 del mattino.',
    price: 15,
  ),
  Event(
    id: '2',
    title: 'Quiz Night & Birre Artigianali',
    venueName: 'The Hop House',
    city: 'Milano',
    venueType: VenueType.pub,
    dateTime: DateTime(2026, 12, 19, 21),
    description:
        'Formate le squadre e sfidatevi a quiz di cultura generale. '
        'Il team vincitore si porta a casa un giro di birre.',
    price: 0,
  ),
  Event(
    id: '3',
    title: 'Aperitivo al Tramonto',
    venueName: 'Velvet Lounge',
    city: 'Roma',
    venueType: VenueType.cocktailBar,
    dateTime: DateTime(2026, 12, 20, 19),
    description:
        'Cocktail di stagione e musica lounge dal vivo. '
        'Ingresso con primo drink incluso.',
    price: 12,
  ),
  Event(
    id: '4',
    title: 'Techno Warehouse',
    venueName: 'Officina 12',
    city: 'Bologna',
    venueType: VenueType.club,
    dateTime: DateTime(2026, 12, 26, 23),
    description:
        'Una notte di techno senza compromessi in un ex magazzino '
        'industriale, con tre artisti della scena underground.',
    price: 20,
  ),
  Event(
    id: '5',
    title: 'Live Music Friday',
    venueName: 'The Black Barrel',
    city: 'Bologna',
    venueType: VenueType.pub,
    dateTime: DateTime(2026, 12, 29, 22),
    description:
        'Rock e blues dal vivo con una band locale. '
        'Birra alla spina in offerta per tutta la serata.',
    price: 5,
  ),
  Event(
    id: '6',
    title: 'Cocktail Masterclass',
    venueName: 'Midnight Spritz',
    city: 'Milano',
    venueType: VenueType.cocktailBar,
    dateTime: DateTime(2027, 1, 3, 20, 30),
    description:
        'Il barman ti insegna a preparare tre grandi classici, '
        'e poi li assaggi insieme agli altri partecipanti.',
    price: 25,
  ),
];