import '../models/event.dart';

// The id of the demo venue manager (see sample_users.dart): owner of Club Aurora
const String _clubAuroraOwnerId = 'u2';

// Placeholder owner of all the other sample events. No user has this id.
const String _demoOwnerId = 'demo-owner';

/// Eventi di esempio, usati finché non avremo un database.
final List<Event> sampleEvents = [
  Event(
    id: '1',
    ownerId: _clubAuroraOwnerId,
    title: 'Notte Neon',
    venueName: 'Club Aurora',
    city: 'Roma',
    venueType: VenueType.club,
    startEventTime: DateTime(2026, 12, 18, 23, 30),
    endEventTime: DateTime(2026, 12, 19, 5, 0),
    description:
        'La serata più luminosa dell\'inverno: luci al neon, '
        'DJ resident e ospite internazionale fino alle 5 del mattino.',
    price: 15,
  ),
  Event(
    id: '2',
    ownerId: _demoOwnerId,
    title: 'Quiz Night & Birre Artigianali',
    venueName: 'The Hop House',
    city: 'Milano',
    venueType: VenueType.pub,
    startEventTime: DateTime(2026, 12, 19, 21, 0),
    endEventTime: DateTime(2026, 12, 20, 0, 30),
    description:
        'Formate le squadre e sfidatevi a quiz di cultura generale. '
        'Il team vincitore si porta a casa un giro di birre.',
    price: 0,
  ),
  Event(
    id: '3',
    ownerId: _demoOwnerId,
    title: 'Aperitivo al Tramonto',
    venueName: 'Velvet Lounge',
    city: 'Roma',
    venueType: VenueType.cocktailBar,
    startEventTime: DateTime(2026, 12, 20, 19, 0),
    endEventTime: DateTime(2026, 12, 20, 23, 0),
    description:
        'Cocktail di stagione e musica lounge dal vivo. '
        'Ingresso con primo drink incluso.',
    price: 12,
  ),
  Event(
    id: '4',
    ownerId: _demoOwnerId,
    title: 'Techno Warehouse',
    venueName: 'Officina 12',
    city: 'Bologna',
    venueType: VenueType.club,
    startEventTime: DateTime(2026, 12, 26, 23, 0),
    endEventTime: DateTime(2026, 12, 27, 6, 0),
    description:
        'Una notte di techno senza compromessi in un ex magazzino '
        'industriale, con tre artisti della scena underground.',
    price: 20,
  ),
  Event(
    id: '5',
    ownerId: _demoOwnerId,
    title: 'Live Music Friday',
    venueName: 'The Black Barrel',
    city: 'Bologna',
    venueType: VenueType.pub,
    startEventTime: DateTime(2026, 12, 29, 22, 0),
    endEventTime: DateTime(2026, 12, 30, 2, 0),
    description:
        'Rock e blues dal vivo con una band locale. '
        'Birra alla spina in offerta per tutta la serata.',
    price: 5,
  ),
  Event(
    id: '6',
    ownerId: _demoOwnerId,
    title: 'Cocktail Masterclass',
    venueName: 'Midnight Spritz',
    city: 'Milano',
    venueType: VenueType.cocktailBar,
    startEventTime: DateTime(2027, 1, 3, 20, 30),
    endEventTime: DateTime(2027, 1, 3, 23, 30),
    description:
        'Il barman ti insegna a preparare tre grandi classici, '
        'e poi li assaggi insieme agli altri partecipanti.',
    price: 25,
  ),
  Event(
    id: '7',
    ownerId: _demoOwnerId,
    title: 'Capodanno Anni \'90',
    venueName: 'Palazzo Reale Club',
    city: 'Torino',
    venueType: VenueType.club,
    startEventTime: DateTime(2026, 12, 31, 22, 30),
    endEventTime: DateTime(2027, 1, 1, 5, 30),
    description:
        'Festeggia l\'arrivo del nuovo anno con le migliori hit eurodance, '
        'pop e hip-hop degli anni \'90. Brindisi di mezzanotte incluso.',
    price: 45,
  ),
  Event(
    id: '8',
    ownerId: _demoOwnerId,
    title: 'Stand-Up Comedy Night',
    venueName: 'Off Topic Pub',
    city: 'Torino',
    venueType: VenueType.pub,
    startEventTime: DateTime(2026, 12, 22, 21, 30),
    endEventTime: DateTime(2026, 12, 23, 0, 0),
    description:
        'Cinque comici emergenti sul palco per una serata senza filtri. '
        'Posti limitati, consumazione obbligatoria al bancone.',
    price: 8,
  ),
  Event(
    id: '9',
    ownerId: _demoOwnerId,
    title: 'Jazz & Gin Tasting',
    venueName: 'Botanica Speakeasy',
    city: 'Firenze',
    venueType: VenueType.cocktailBar,
    startEventTime: DateTime(2026, 12, 21, 21, 0),
    endEventTime: DateTime(2026, 12, 22, 0, 30),
    description:
        'Degustazione guidata di quattro gin artigianali toscani '
        'accompagnata da un quartetto jazz dal vivo in atmosfera intima.',
    price: 30,
  ),
  Event(
    id: '10',
    ownerId: _demoOwnerId,
    title: 'Reggaeton & Latin Vibes',
    venueName: 'La Isla Club',
    city: 'Napoli',
    venueType: VenueType.club,
    startEventTime: DateTime(2026, 12, 27, 23, 30),
    endEventTime: DateTime(2026, 12, 28, 4, 30),
    description:
        'Ritmi latini, dembow e animazione tutta la notte. '
        'Ingresso omaggio per chi entra entro mezzanotte e mezza.',
    price: 15,
  ),
  Event(
    id: '11',
    ownerId: _demoOwnerId,
    title: 'Champions & Birra: Serata Maxischermo',
    venueName: 'Old Dubliner',
    city: 'Roma',
    venueType: VenueType.pub,
    startEventTime: DateTime(2027, 1, 20, 20, 45),
    endEventTime: DateTime(2027, 1, 20, 23, 30),
    description:
        'Vivi le emozioni del grande calcio europeo su maxischermo 4K '
        'con menù speciale burger e pinta media.',
    price: 0,
  ),
  Event(
    id: '12',
    ownerId: _demoOwnerId,
    title: 'Silent Disco in Terrazza',
    venueName: 'Skyline Bar',
    city: 'Napoli',
    venueType: VenueType.cocktailBar,
    startEventTime: DateTime(2027, 1, 9, 22, 0),
    endEventTime: DateTime(2027, 1, 10, 2, 30),
    description:
        'Tre DJ suonano contemporaneamente su tre canali diversi: '
        'indossa le cuffie luminose e scegli la tua musica con vista golfo.',
    price: 18,
  ),
  Event(
    id: '13',
    ownerId: _demoOwnerId,
    title: 'Karaoke Trash & Indie',
    venueName: 'Cantina Social',
    city: 'Firenze',
    venueType: VenueType.pub,
    startEventTime: DateTime(2027, 1, 8, 22, 30),
    endEventTime: DateTime(2027, 1, 9, 2, 0),
    description:
        'Sali sul palco e canta a squarciagola i grandi classici italiani '
        'e le hit indie. Nessun giudizio, solo divertimento.',
    price: 0,
  ),
  Event(
    id: '14',
    ownerId: _demoOwnerId,
    title: 'Vinyl Only: House & Disco',
    venueName: 'Groove Basement',
    city: 'Milano',
    venueType: VenueType.club,
    startEventTime: DateTime(2027, 1, 15, 23, 30),
    endEventTime: DateTime(2027, 1, 16, 5, 0),
    description:
        'Solo dischi in vinile selezionati dai migliori collezionisti '
        'della scena house e disco funk europea.',
    price: 18,
  ),
  Event(
    id: '15',
    ownerId: _demoOwnerId,
    title: 'Serata Giochi da Tavolo & Idromele',
    venueName: 'La Taverna del Drago',
    city: 'Bologna',
    venueType: VenueType.pub,
    startEventTime: DateTime(2027, 1, 12, 20, 30),
    endEventTime: DateTime(2027, 1, 13, 0, 30),
    description:
        'Oltre 200 giochi in scatola a disposizione dei tavoli, '
        'accompagnati da birre scure, sidro e idromele artigianale.',
    price: 5,
  ),
  Event(
    id: '16',
    ownerId: _demoOwnerId,
    title: 'Burlesque & Velvet Cabaret',
    venueName: 'Le Rouge',
    city: 'Milano',
    venueType: VenueType.cocktailBar,
    startEventTime: DateTime(2027, 1, 16, 21, 30),
    endEventTime: DateTime(2027, 1, 17, 1, 30),
    description:
        'Spettacolo retrò anni \'20 tra piume, musica swing e '
        'signature cocktail ispirati all\'epoca del proibizionismo.',
    price: 22,
  ),
  Event(
    id: '17',
    ownerId: _demoOwnerId,
    title: 'Drum & Bass Night',
    venueName: 'Bunker 84',
    city: 'Torino',
    venueType: VenueType.club,
    startEventTime: DateTime(2027, 1, 22, 23, 30),
    endEventTime: DateTime(2027, 1, 23, 5, 0),
    description:
        'Bassi potenti e ritmi serrati a 174 BPM con impianto audio '
        'potenziato e visual show immersivo.',
    price: 14,
  ),
  Event(
    id: '18',
    ownerId: _demoOwnerId,
    title: 'Acoustic Sunday Brunch & Spritz',
    venueName: 'Giardino d\'Inverno',
    city: 'Firenze',
    venueType: VenueType.cocktailBar,
    startEventTime: DateTime(2027, 1, 24, 12, 30),
    endEventTime: DateTime(2027, 1, 24, 16, 30),
    description:
        'Domenica rilassante nella serra riscaldata: brunch dolce e salato, '
        'selezione di spritz aromatici e chitarra acustica.',
    price: 28,
  ),
  Event(
    id: '19',
    ownerId: _demoOwnerId,
    title: 'Torneo di Freccette & Birra a Caduta',
    venueName: 'Crossroads Tavern',
    city: 'Napoli',
    venueType: VenueType.pub,
    startEventTime: DateTime(2027, 1, 28, 21, 0),
    endEventTime: DateTime(2027, 1, 29, 1, 0),
    description:
        'Iscrizione singola o a coppie per il torneo mensile del pub. '
        'In palio buoni consumazione e gadget ufficiali.',
    price: 10,
  ),
  Event(
    id: '20',
    ownerId: _clubAuroraOwnerId,
    title: 'Afterhours Sunrise Session',
    venueName: 'Club Aurora',
    city: 'Roma',
    venueType: VenueType.club,
    startEventTime: DateTime(2027, 1, 31, 4, 0),
    endEventTime: DateTime(2027, 1, 31, 10, 0),
    description:
        'Per chi non vuole mai andare a dormire: musica minimal e deep '
        'dalle 4 del mattino fino a colazione inclusa nel biglietto.',
    price: 16,
  ),
];