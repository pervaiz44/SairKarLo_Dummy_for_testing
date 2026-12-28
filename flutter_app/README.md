# SairKarLo — Flutter App

**Discover More. Travel Smarter.**

SairKarLo is a Pakistan-based smart travel planning and local tourism
marketplace. This Flutter app brings destination discovery, hotels and
guesthouses, car rentals, budget planning and packing checklists together
in one place, so travellers can plan a complete trip to Northern Pakistan
without jumping between dozens of websites and phone calls.

> **Status:** In development / testing. Prices shown in the app are sample
> estimates for planning purposes, not live booking rates. Online booking
> is coming soon.

## Screenshots

The UI uses Material 3 design with an emerald/teal palette and amber
accent, matching the SairKarLo wordmark. Destination, hotel and car cards
use gradient banners with icons instead of photo assets, so the project
contains no binary image files and runs anywhere. Real photography can be
dropped in later by replacing the gradient containers with `Image` widgets.

## Features

- **Home** — hero banner, destination cards (Hunza, Skardu,
  Naran/Kaghan) and quick shortcuts to every section
- **Destination guides** — about, best time to visit, top places,
  estimated costs and hotels in that destination
- **Hotels & guesthouses** — filter by destination, star ratings and
  price per night in PKR
- **Rent a car** — seats, price per day, driver included
- **Budget planner** — destination, days, travellers, hotel tier and car
  produce a live, itemised estimate in PKR with a per-person split
- **Packing checklist** — mountain essentials with categories, progress
  bar and reset

## Destinations

- **Hunza** (Gilgit-Baltistan) — Karimabad, Baltit & Altit Forts, Attabad
  Lake, Passu Cones, Khunjerab Pass
- **Skardu** (Gilgit-Baltistan) — Shangrila Resort, Katpana Cold Desert,
  Shigar Fort, Deosai Plains
- **Naran / Kaghan** (Khyber Pakhtunkhwa) — Lake Saif-ul-Malook, Lulusar
  Lake, Babusar Top, Shogran and Siri Paye

More destinations (starting with Swat) are planned.

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install)
(Dart SDK `>=3.0.0 <4.0.0`). The app has **no external package
dependencies** — only the Flutter SDK — so it runs anywhere.

```bash
git clone https://github.com/pervaiz44/SairKarLo_Dummy_for_testing.git
cd SairKarLo_Dummy_for_testing/flutter_app
flutter pub get
flutter run
```

> **Note:** this folder contains the Dart source (`lib/`), `pubspec.yaml`
> and tests. If the platform folders (`android/`, `ios/`) are missing in
> your checkout, generate them once with:
>
> ```bash
> flutter create --project-name sairkarlo --org com.sairkarlo .
> ```
>
> Then restore `lib/` and `pubspec.yaml` from git if the template
> overwrote them (`git checkout -- lib pubspec.yaml`), and run
> `flutter pub get` again.

Run the tests with:

```bash
flutter test
```

## Project structure

```
flutter_app/
├── pubspec.yaml
├── analysis_options.yaml
├── lib/
│   ├── main.dart                 # App entry point, shell, bottom navigation
│   ├── theme.dart                # Brand colours and Material 3 theme
│   ├── models.dart               # Destination, Hotel, CarRental, PackingItem
│   ├── data.dart                 # Sample destinations, hotels, cars, checklist
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── destination_detail_screen.dart
│   │   ├── hotels_screen.dart
│   │   ├── cars_screen.dart
│   │   ├── budget_screen.dart
│   │   └── checklist_screen.dart
│   └── widgets/
│       ├── wordmark.dart         # SairKarLo wordmark (amber "i")
│       ├── hotel_card.dart
│       ├── rating_stars.dart
│       └── section_header.dart
└── test/
    └── widget_test.dart
```

## Tech

- Flutter / Dart, Material 3
- No external packages, no image assets (gradients + icons in code)
- Branding: emerald `#0E9F6E`, deep green `#14532D`, teal `#0B5563`,
  navy `#0A2A5E`, amber `#F5B301`

## Roadmap

- Real hotel and transport partner listings with WhatsApp booking inquiries
- Live weather and road status per destination
- Personalised itineraries and saved trips
- Real destination photography
- Play Store release

## Author

**Muhammad Pervaiz**
BS Software Engineering undergraduate, Hazara University, Mansehra
GitHub: [@pervaiz44](https://github.com/pervaiz44)
