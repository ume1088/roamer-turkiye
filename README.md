# Roamer Türkiye

**Discover Türkiye. Plan Your Journey.**

Roamer Türkiye is a Flutter mobile app for discovering places across Türkiye. Users can sign up, browse 19 destinations with search and category filters, see live weather, save favourites, edit their profile, and set reminders.

Built as the Coursera Mobile App Development Capstone Project.

## Features

- Sign up and log in with validation and clear error messages (accounts are saved on the device)
- Home screen with the app logo, search, category filters, and a photo grid of destinations
- Destination detail screen with photo, description, highlights, and live weather
- Favourites saved in local storage, still there after restarting the app
- Settings menu (gear icon) with Personal Info, Notifications, My Favourites, Saved Data, About, and Sign Out
- Personal Info screen to edit username and country
- Notifications screen: enable or disable, add reminders with date and time, test notification
- Saved Data screen that shows what is stored in local storage

## User stories

| # | User story | Screen | Acceptance criteria |
|---|---|---|---|
| 1 | As a new user, I want to sign up with a username, email, and password so that I have my own account. | Sign Up | Three fields; validation messages; error if the email is already used; link to Login |
| 2 | As a returning user, I want to log in with my email and password so that I can access my saved data. | Login | Two fields; error for unknown email or wrong password; link to Sign Up; session remembered |
| 3 | As a user, I want a home screen with the app logo and a list of destinations so that I can start exploring. | Home | Logo in the header; search; category filters; destination cards with photos |
| 4 | As a user, I want to open a destination to see its details so that I can learn about it. | Destination Details | Tapping a card opens photo, name, location, description, highlights |
| 5 | As a user, I want to save destinations to favourites and see them again after restarting the app so that I do not lose them. | Favourites | Heart toggle; saved list persists after restart (local storage) |
| 6 | As a user, I want to see the current weather for a destination so that I can plan what to wear. | Destination Details | Live data from an external API; loading and error states with retry |
| 7 | As a user, I want a settings menu reachable from the main screen so that I can manage the app in one place. | Settings | Gear icon on Home; menu items open their screens |
| 8 | As a user, I want to edit my profile (username and country) so that the app feels personal. | Personal Info | Changes are saved and still there after restart |
| 9 | As a user, I want to enable notifications, set reminders, and send a test notification so that I do not miss my plans. | Notifications | Enable/disable switch; reminder with date and time; test notification appears |

## Screens and stories

| Screen | Story |
|---|---|
| Login | 2 |
| Sign Up | 1 |
| Home | 3 |
| Destination Details | 4, 6 |
| My Favourites | 5 |
| Settings | 7 |
| Personal Info | 8 |
| Notifications | 9 |
| Saved Data | 5 (evidence of local storage) |

## Tech stack

| Area | Choice |
|---|---|
| Framework | Flutter / Dart (Android) |
| Local storage | shared_preferences |
| External APIs | Open-Meteo (weather), Wikipedia REST API (destination photos) |
| Networking | http |
| Notifications | flutter_local_notifications, timezone |

## Design

Colours: Deep Burgundy `#702C3D`, Champagne `#F5E6D2`, Warm Ivory `#FFF9F1`, Muted Rose `#B98978`, Charcoal `#30272A`, Soft Beige `#EAD8C7`.

Figma wireframes: _add your Figma link here_

## Project structure

```
lib/
  main.dart
  theme.dart
  data/countries.dart
  models/destination.dart
  services/        storage_service, weather_service, wiki_image_service, notification_service
  screens/         login, register, home, detail, favourites, settings, profile, notifications, storage_viewer
  widgets/         app_logo, app_background, destination_image
documentation/screenshots/   evidence screenshots for the capstone
```

## Setup

```bash
git clone https://github.com/ume1088/roamer-turkiye.git
cd roamer-turkiye
flutter pub get
flutter run
```

Requirements:
- An Android emulator or phone (notifications need Android).
- No API keys are needed. Open-Meteo and the Wikipedia REST API are free and keyless.
- The app uses the INTERNET permission in `AndroidManifest.xml` for weather and photos.
- Notifications use `POST_NOTIFICATIONS` and core library desugaring (configured in `android/app/build.gradle.kts`).

## API configuration

No secrets are stored in this project.

- Weather: `https://api.open-meteo.com/v1/forecast` (current temperature, weather code, wind speed)
- Photos: `https://en.wikipedia.org/api/rest_v1/page/summary/<title>` (thumbnail image)

## Known limitations

- Accounts and passwords are stored on the device in plain text. This is acceptable for a learning project but not for a real app, which would use a backend.
- Reminders are one-time and may arrive a few minutes late (inexact scheduling).
- Weather and photos need an internet connection. Places show a placeholder if they cannot load.

## Image credits

Photos: Wikipedia / Wikimedia Commons. Weather data: Open-Meteo.