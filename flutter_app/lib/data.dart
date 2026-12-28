import 'models.dart';

/// Sample content for SairKarLo, consistent with the website and the native
/// Android app in this repository. Prices are estimates for planning, not
/// live booking rates.

const List<Destination> destinations = <Destination>[
  Destination(
    name: 'Hunza',
    region: 'Gilgit-Baltistan',
    tagline: 'Apricot orchards, ancient forts and snow peaks',
    about:
        'A legendary valley of apricot orchards, ancient forts and snow '
        'peaks, watched over by Rakaposhi and Lady Finger.',
    bestTime:
        'April to October — blossom in April, golden autumn in October.',
    topPlaces: <String>[
      'Baltit Fort',
      'Altit Fort',
      "Eagle's Nest",
      'Attabad Lake',
      'Passu Cones',
      'Hussaini Suspension Bridge',
      'Khunjerab Pass',
    ],
    hotelRange: 'PKR 6,000–25,000 / night',
    foodPerPersonPerDay: 2500,
    transportNote: 'Local jeep PKR 12,000–18,000 / day',
    gradientStart: 0xFF0B5563,
    gradientEnd: 0xFF0E9F6E,
  ),
  Destination(
    name: 'Skardu',
    region: 'Gilgit-Baltistan',
    tagline: 'Gateway to K2 and the great Karakoram',
    about:
        'Gateway to K2 and the great Karakoram — cold deserts, turquoise '
        'lakes and the Indus river.',
    bestTime:
        'May to September, when roads and flights are most reliable.',
    topPlaces: <String>[
      'Shangrila Resort',
      'Upper Kachura Lake',
      'Katpana Cold Desert',
      'Shigar Fort',
      'Manthokha Waterfall',
      'Deosai Plains',
    ],
    hotelRange: 'PKR 5,000–22,000 / night',
    foodPerPersonPerDay: 2500,
    transportNote: '4x4 hire PKR 14,000–20,000 / day',
    gradientStart: 0xFF14532D,
    gradientEnd: 0xFF2F9E6E,
  ),
  Destination(
    name: 'Naran / Kaghan',
    region: 'Khyber Pakhtunkhwa',
    tagline: 'Green meadows, pine forests and the Kunhar river',
    about:
        'Green meadows, pine forests and the Kunhar river — a favourite '
        'summer escape, a day\'s drive from Islamabad.',
    bestTime: 'June to September; snow closes roads in winter.',
    topPlaces: <String>[
      'Lake Saif-ul-Malook',
      'Lulusar Lake',
      'Babusar Top',
      'Shogran',
      'Siri Paye Meadows',
      'Kunhar River Rafting',
    ],
    hotelRange: 'PKR 4,500–18,000 / night',
    foodPerPersonPerDay: 2200,
    transportNote: 'Jeep to Saif-ul-Malook PKR 6,000–9,000 return',
    gradientStart: 0xFF0A2A5E,
    gradientEnd: 0xFF12836F,
  ),
];

const List<Hotel> hotels = <Hotel>[
  Hotel(
    name: 'Hunza Serena Inn',
    area: 'Karimabad, Hunza',
    destination: 'Hunza',
    pricePerNight: 24500,
    rating: 4.8,
  ),
  Hotel(
    name: "Eagle's Nest Hotel",
    area: 'Duikar, Hunza',
    destination: 'Hunza',
    pricePerNight: 9800,
    rating: 4.6,
  ),
  Hotel(
    name: 'Hunza View Hotel',
    area: 'Karimabad, Hunza',
    destination: 'Hunza',
    pricePerNight: 6500,
    rating: 4.3,
  ),
  Hotel(
    name: 'Shangrila Resort',
    area: 'Lower Kachura, Skardu',
    destination: 'Skardu',
    pricePerNight: 22000,
    rating: 4.7,
  ),
  Hotel(
    name: 'Skardu Serena Shigar Fort',
    area: 'Shigar, Skardu',
    destination: 'Skardu',
    pricePerNight: 21000,
    rating: 4.8,
  ),
  Hotel(
    name: 'Hotel One Skardu',
    area: 'Airport Road, Skardu',
    destination: 'Skardu',
    pricePerNight: 7500,
    rating: 4.2,
  ),
  Hotel(
    name: 'Hotel Pine Park',
    area: 'Main Bazaar, Naran',
    destination: 'Naran / Kaghan',
    pricePerNight: 8900,
    rating: 4.4,
  ),
  Hotel(
    name: 'Rose Valley Hotel',
    area: 'Jheel Road, Naran',
    destination: 'Naran / Kaghan',
    pricePerNight: 6200,
    rating: 4.1,
  ),
  Hotel(
    name: 'Arcadian Sprucewoods',
    area: 'Shogran, Kaghan',
    destination: 'Naran / Kaghan',
    pricePerNight: 15500,
    rating: 4.6,
  ),
];

const List<CarRental> cars = <CarRental>[
  CarRental(
    name: 'Suzuki Mehran / Alto',
    seats: 4,
    pricePerDay: 4500,
    note: 'Best for short local trips',
  ),
  CarRental(
    name: 'Toyota Corolla',
    seats: 5,
    pricePerDay: 8500,
    note: 'Comfortable for families',
  ),
  CarRental(
    name: 'Toyota Hiace (Grand Cabin)',
    seats: 14,
    pricePerDay: 16000,
    note: 'Ideal for groups',
  ),
  CarRental(
    name: 'Toyota Prado 4x4',
    seats: 7,
    pricePerDay: 20000,
    note: 'For Deosai, Khunjerab and rough roads',
  ),
  CarRental(
    name: 'Jeep (Willys / CJ)',
    seats: 6,
    pricePerDay: 11000,
    note: 'For Lake Saif-ul-Malook and Siri Paye',
  ),
];

const List<PackingItem> packingItems = <PackingItem>[
  PackingItem(label: 'CNIC / Passport copies', category: 'Documents'),
  PackingItem(label: 'Warm jacket and layers', category: 'Clothing'),
  PackingItem(label: 'Comfortable trekking shoes', category: 'Clothing'),
  PackingItem(label: 'Sunscreen and sunglasses', category: 'Essentials'),
  PackingItem(label: 'Power bank and chargers', category: 'Essentials'),
  PackingItem(label: 'Basic medicines and first aid', category: 'Health'),
  PackingItem(label: 'Water bottle', category: 'Essentials'),
  PackingItem(
    label: 'Cash in small notes (ATMs are limited)',
    category: 'Money',
  ),
  PackingItem(label: 'Rain cover / umbrella', category: 'Clothing'),
  PackingItem(
    label: 'Camera or phone storage cleared',
    category: 'Essentials',
  ),
  PackingItem(label: 'Snacks for long drives', category: 'Food'),
  PackingItem(label: 'Torch / headlamp', category: 'Essentials'),
];

/// Formats an amount as e.g. "PKR 24,500".
String formatPkr(num amount) {
  final int value = amount.round();
  final String digits = value.abs().toString();
  final StringBuffer buffer = StringBuffer(value < 0 ? '-PKR ' : 'PKR ');
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return buffer.toString();
}
