# Talabat

A Talabat-style food-delivery app built with Flutter, BLoC and clean architecture. **Work in progress.**

## Features

- Onboarding flow (4 screens) with animated splash screens
- Firebase Authentication: email sign-up and login, OTP verification, forgot-password flow
- Location access flow with live location and route tracking on Google Maps (polylines, geocoding)
- Media handling: image picker with local caching (Hive)
- Offline-aware UI: connectivity checks, shimmer loading states, cached network images

## Tech stack

- **Flutter** (Dart >= 3.8.1)
- **State management:** flutter_bloc + provider, dependency injection with get_it
- **Backend:** Firebase Auth, Cloud Firestore, Cloud Functions
- **Local storage:** Hive, SharedPreferences
- **Maps & location:** google_maps_flutter, geolocator, geocoding, flutter_polyline_points
- **Architecture:** clean architecture (data / domain / presentation), repository pattern, dartz for functional error handling

## Project structure

```
lib/
  data/          datasources (remote + local), repository implementations
  domain/        repository contracts, entities
  presentation/  cubits (BLoC), pages and widgets
```

## Getting started

1. Install the Flutter SDK (Dart >= 3.8.1).
2. Clone the repo and run `flutter pub get`.
3. Add your own Firebase configuration (`google-services.json` / `firebase_options.dart`) — these are not committed.
4. Add your Google Maps API key for Android/iOS.
5. `flutter run`

## Status

In active development. Auth and location flows work; restaurant catalog, cart and ordering are next.
