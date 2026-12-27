# SairKarLo Android App

Native Java Android app for SairKarLo — smart travel planning for Northern
Pakistan (Hunza, Skardu, Naran/Kaghan). Version 1.0 test build, fully
offline, sample data. All content is in English.

- Package: `com.sairkarlo.app`
- minSdk: 24 (Android 7.0)
- targetSdk: 34
- No external dependencies; single Activity with programmatic UI

## Sections

- **Home** — Hunza, Skardu and Naran/Kaghan cards with detail screens
  (about, best time to visit, top places, estimated costs)
- **Hotels** — 9 sample hotels (3 per destination) with area, PKR/night
  and star rating, filterable by destination
- **Cars** — 5 vehicles with seats, PKR/day, driver included
- **Budget** — budget planner with itemised PKR breakdown and per-person cost
- **Checklist** — packing checklist saved on the phone (SharedPreferences)

Hotel and car prices are sample estimates, not live booking rates.

## Project structure

```
app/
  AndroidManifest.xml
  build.sh
  src/com/sairkarlo/app/MainActivity.java
```

## Building

`build.sh` compiles and packages a debug-signed APK using JDK 17 and the
Android SDK command-line tools (build-tools 34, platform 34), without
Gradle or Android Studio:

```sh
./build.sh
```

Note: binary image assets (launcher icons, destination banners and the logo
PNG) and the debug keystore are **not** included in this repository. The
logo is available as [`../logo.svg`](../logo.svg) in the repository root.
To rebuild the exact test APK you will need to supply your own
`res/` images and a signing keystore.
