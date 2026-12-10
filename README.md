# Roamer Türkiye

**Discover Türkiye. Plan Your Journey.**

Roamer Türkiye is a Flutter mobile app for discovering destinations across Türkiye. Users can sign up, browse places, save favourites, check live weather, and set reminders. Later versions add trip planning and packing checklists. It is not a booking, hotel, flight, or payment app.

Built as the Coursera Mobile App Development Capstone Project.

> **Status:** planning. Nothing here is claimed as implemented until it is built, tested, and tracked in [CAPSTONE_SUBMISSION_CHECKLIST.md](CAPSTONE_SUBMISSION_CHECKLIST.md).

## User stories

| # | User story | Screen | Acceptance criteria |
|---|---|---|---|
| 1 | As a new user, I want to sign up with a username, email, and password so that I have my own account. | Sign Up | Three fields; validation messages; error shown if the email is already used; link to Login |
| 2 | As a returning user, I want to log in with my email and password so that I can access my saved data. | Login | Two fields; error shown for wrong credentials; link to Sign Up; session remembered |
| 3 | As a user, I want a home screen with the app logo and a list of destinations so that I can start exploring. | Home | Logo in header; destination cards with photos |
| 4 | As a user, I want to open a destination to see its details so that I can learn about it. | Destination Details | Tapping a card opens a screen with photo, name, location, description, attractions |
| 5 | As a user, I want to save destinations to favourites and see them again after restarting the app so that I do not lose them. | Favourites / Profile | Favourite toggle; list persists after restart (local storage) |
| 6 | As a user, I want to see the current weather for a destination so that I can plan what to wear. | Destination Details | Live data from an external API; loading and error states |
| 7 | As a user, I want a settings menu reachable from the main screen so that I can manage the app in one place. | Settings Menu | Settings icon visible; menu items open their screens |
| 8 | As a user, I want to edit my profile and choose appearance options so that the app feels personal. | Settings screen(s) | Changes are saved and still there after restart |
| 9 | As a user, I want to enable notifications, configure reminders, and send a test notification so that I do not miss my plans. | Notifications | Enable/disable toggle; reminder date and time; test notification appears |

## Planned extras (after the required features)

Trip creation and itineraries, packing checklist, English/Türkçe language switch, light/dark theme, onboarding.

## Tech stack

| Area | Choice |
|---|---|
| Framework | Flutter / Dart (Android first) |
| State management | Provider |
| Navigation | go_router |
| Authentication | Firebase Auth (email/password, Google) |
| Local storage | SQLite and SharedPreferences |
| External API | Open-Meteo (weather, no key needed) |
| Notifications | flutter_local_notifications |

## Design

Colours: Deep Burgundy `#702C3D`, Champagne `#F5E6D2`, Warm Ivory `#FFF9F1`, Muted Rose `#B98978`, Charcoal `#30272A`, Soft Beige `#EAD8C7`.
Fonts: Playfair Display (headings), Poppins (body).
Figma wireframes: _link to be added_

## Setup

```bash
git clone <repo-url>
cd roamer-turkiye
flutter pub get
flutter run
```

Firebase: _steps to be added (create project, add Android app, add SHA-1, place `google-services.json`)._

## API configuration

Open-Meteo needs no API key. Any future key stays in an untracked local file and is never committed.

## Image credits

_Photo sources and licences to be listed here._