/// Data models for SairKarLo.
///
/// Colours are stored as ARGB integer values so the models stay free of
/// Flutter imports; the UI converts them with `Color(value)`.

class Destination {
  const Destination({
    required this.name,
    required this.region,
    required this.tagline,
    required this.about,
    required this.bestTime,
    required this.topPlaces,
    required this.hotelRange,
    required this.foodPerPersonPerDay,
    required this.transportNote,
    required this.gradientStart,
    required this.gradientEnd,
  });

  final String name;
  final String region;
  final String tagline;
  final String about;
  final String bestTime;
  final List<String> topPlaces;

  /// Human-readable hotel price range, e.g. "PKR 6,000–25,000 / night".
  final String hotelRange;

  /// Estimated food cost per person per day, in PKR.
  final int foodPerPersonPerDay;

  /// Human-readable local transport estimate.
  final String transportNote;

  /// ARGB values for the destination card gradient.
  final int gradientStart;
  final int gradientEnd;
}

class Hotel {
  const Hotel({
    required this.name,
    required this.area,
    required this.destination,
    required this.pricePerNight,
    required this.rating,
  });

  final String name;
  final String area;

  /// Must match a [Destination.name], e.g. "Hunza".
  final String destination;

  /// Sample price per night, in PKR.
  final int pricePerNight;

  /// Rating out of 5.
  final double rating;
}

class CarRental {
  const CarRental({
    required this.name,
    required this.seats,
    required this.pricePerDay,
    required this.note,
  });

  final String name;
  final int seats;

  /// Sample price per day, in PKR, driver included.
  final int pricePerDay;

  final String note;
}

class PackingItem {
  const PackingItem({required this.label, required this.category});

  final String label;
  final String category;
}
