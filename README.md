# SairKarLo

**Discover More. Travel Smarter.**

SairKarLo is a Pakistan-based smart travel planning and local tourism
marketplace app. It brings destination discovery, hotels and guesthouses,
car rentals, budget planning and packing checklists together in one place,
so travellers can plan a complete trip to Northern Pakistan without jumping
between dozens of websites and phone calls.

> **Status:** In development / testing. Prices shown in the app are sample
> estimates for planning purposes, not live booking rates. Online booking
> is coming soon.

## Destinations

SairKarLo currently focuses on three regions of Northern Pakistan:

- **Hunza** (Gilgit-Baltistan) — Karimabad, Baltit & Altit Forts, Attabad
  Lake, Passu Cones, Khunjerab Pass
- **Skardu** (Gilgit-Baltistan) — Shangrila Resort, Katpana Cold Desert,
  Shigar Fort, Deosai Plains
- **Naran / Kaghan** (Khyber Pakhtunkhwa) — Lake Saif-ul-Malook, Lulusar
  Lake, Babusar Top, Shogran and Siri Paye

More destinations (starting with Swat) are planned.

## Features

- Destination guides with best time to visit, top places and estimated costs
- Hotels & guesthouses with area, price per night and ratings
- Rent a car listings with seats and price per day (driver included)
- Budget planner: destination, days, travellers, hotel tier and transport
  produce an itemised estimate in PKR
- Packing checklist for mountain travel

## The app

The Flutter app lives in [`flutter_app/`](flutter_app/). It is built with
Flutter and Material 3, with an emerald/teal and amber brand theme and five
sections: Home, Hotels, Cars, Budget and Checklist. See
[`flutter_app/README.md`](flutter_app/README.md) for the full feature list
and project structure.

### How to run

```bash
cd flutter_app
flutter pub get
flutter run
```

If the platform folders (`android/`, `ios/`) are missing, generate them
once with `flutter create --project-name sairkarlo --org com.sairkarlo .`
inside `flutter_app/`, then run the commands above.

## Tech

- Flutter (Dart), Material 3
- No external packages — only the Flutter SDK
- Branding: emerald/teal with amber accent

## Roadmap

- Real hotel and transport partner listings with WhatsApp booking inquiries
- Weather updates and personalised itineraries
- More destinations, starting with Swat
- Play Store release

## Author

**Muhammad Pervaiz**
BS Software Engineering undergraduate, Hazara University, Mansehra
GitHub: [@pervaiz44](https://github.com/pervaiz44)
