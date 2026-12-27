# SairKarLo

**Discover More. Travel Smarter.**

SairKarLo is a Pakistan-based smart travel planning and local tourism
marketplace. It brings destination discovery, hotels and guesthouses, car
rentals, budget planning and packing checklists together in one place, so
travellers can plan a complete trip to Northern Pakistan without jumping
between dozens of websites and phone calls.

> **Status:** In development / testing. Prices shown in the app and website
> are sample estimates for planning purposes, not live booking rates.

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

## Repository structure

| Folder | What it contains |
| --- | --- |
| [`app/`](app/) | Android app source code (native Java, offline, sample data) |
| [`website/`](website/) | Static website version (HTML, CSS, JavaScript) |
| [`logo.svg`](logo.svg) | SairKarLo logo (SVG) |

## Android app

The app in [`app/`](app/) is a native Java Android application
(package `com.sairkarlo.app`, minSdk 24 / Android 7.0, targetSdk 34) with no
external dependencies. It works fully offline with sample data and includes
Home, Hotels, Cars, Budget and Checklist sections. See
[`app/README.md`](app/README.md) for build instructions.

## Website

The website in [`website/`](website/) is a clean static site
(`index.html`, `style.css`, `script.js`) with the same destinations, hotel
and car listings, a working budget calculator and a packing checklist.
Open `website/index.html` in a browser, or serve the folder with any static
host (for example GitHub Pages).

## Tech

- Android: Java (single Activity, programmatic UI), Android SDK build-tools
- Website: HTML5, CSS3, vanilla JavaScript
- Branding: navy `#0A2A5E`, emerald `#0E9F6E`, orange accent

## Roadmap

- Real hotel and transport partner listings with WhatsApp booking inquiries
- Weather updates and personalised itineraries
- Flutter version of the mobile app
- Play Store release

## Author

**Muhammad Pervaiz**
BS Software Engineering undergraduate, Hazara University, Mansehra
GitHub: [@pervaiz44](https://github.com/pervaiz44)
