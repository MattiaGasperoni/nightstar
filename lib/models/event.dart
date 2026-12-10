/// Le tipologie di locale che organizzano eventi.
enum VenueType 
{
  club('Discoteca'),
  pub('Pub'),
  cocktailBar('Cocktail bar');

  const VenueType(this.label);

  /// Il nome da mostrare nell'interfaccia.
  final String label;
}

/// Un evento organizzato da un locale.
class Event 
{
  const Event(
  {
    required this.id,
    required this.title,
    required this.venueName,
    required this.city,
    required this.venueType,
    required this.dateTime,
    required this.description,
    required this.price,
  });

  final String id;
  final String title;
  final String venueName;
  final String city;
  final VenueType venueType;
  final DateTime dateTime;
  final String description;

  /// Prezzo d'ingresso in euro. 0 significa ingresso gratuito.
  final double price;
}