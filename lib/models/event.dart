// The type of venue 
enum VenueType 
{
  club('Club'),
  pub('Pub'),
  cocktailBar('Cocktail bar');

  const VenueType(this.label);

  // The label of the venue type, used for display purposes
  final String label;
}

// A generic event organized by a venue
class Event 
{
  final String    id;

  // The id of the user (the venue manager) who created the event
  final String    ownerId;

  final String    title;
  final String    venueName;
  final String    city;
  final VenueType venueType;
  final DateTime  startEventTime;
  final DateTime  endEventTime;
  final String    description;

  // Price in euro. If the price is 0, the event is free
  final double price;

  const Event(
  {
    required this.id,
    required this.ownerId,
    required this.title,
    required this.venueName,
    required this.city,
    required this.venueType,
    required this.startEventTime,
    required this.endEventTime,
    required this.description,
    required this.price,
  });
}