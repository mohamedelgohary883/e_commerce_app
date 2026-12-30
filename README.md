# Shopora

**Shopora** is a portfolio Flutter e-commerce app for considered accessories — bags, watches, and finishing touches — built around a warm editorial design, a live product API, and a full light/dark theme system.

![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?logo=dart&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit%20%2F%20flutter__bloc-17483E)
![Platform](https://img.shields.io/badge/Platform-Android%20%C2%B7%20Web-informational)

---

## Screenshots

Real UI captured on an Android emulator against the live product API. Signed-in and guest states were captured with a local test identity (not a real account).

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/welcome.png" width="240" alt="Welcome screen"><br><sub><b>Welcome</b> — onboarding without a skip link</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/sign-in.png" width="240" alt="Sign in screen"><br><sub><b>Sign in</b> — email/password + Google</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/home.png" width="240" alt="Home screen"><br><sub><b>Home</b> — search, chips, editorial banner, catalog</sub></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/product-details.png" width="240" alt="Product details screen"><br><sub><b>Product details</b> — rating, pricing, quantity, add to cart</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/favorites.png" width="240" alt="Favorites screen"><br><sub><b>Favorites</b> — saved on the device</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/cart.png" width="240" alt="Cart screen"><br><sub><b>Cart</b> — quantities, totals, honest checkout notice</sub></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/profile.png" width="240" alt="Profile screen, signed in"><br><sub><b>Profile</b> — signed-in card, menu, log out</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/profile-guest.png" width="240" alt="Profile screen, guest"><br><sub><b>Profile (guest)</b> — sign-in prompt instead of log out</sub></td>
    <td width="33%"></td>
  </tr>
</table>

### Dark mode

Toggle from the sun/moon chip next to the profile button in the home header. The choice applies instantly across every screen and is restored on the next launch (`SharedPreferences`).

<table>
  <tr>
    <td align="center" width="25%"><img src="docs/screenshots/dark-home.png" width="220" alt="Dark home screen"><br><sub><b>Dark home</b> (light counterpart: <code>home.png</code>)</sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/dark-product-details.png" width="220" alt="Dark product details screen"><br><sub><b>Dark product details</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/dark-cart.png" width="220" alt="Dark cart screen"><br><sub><b>Dark cart</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/dark-profile.png" width="220" alt="Dark profile screen"><br><sub><b>Dark profile</b></sub></td>
  </tr>
</table>

The dark palette is token-driven (`#121613` background, `#1C211E` surfaces, `#F2EEE4` ink, `#0F766E` primary actions, `#9FD4C4` accents) — no screen-level hard-coded colors. Product imagery is intentionally left untouched.

---

## Features

- **Onboarding & splash** — brand-led welcome screen with a single clear "Get Started" action (no skip), shown once and remembered on the device.
- **Authentication** — email/password sign-in and sign-up, password reset, and Google Sign-In via Firebase Auth, with friendly mapped error messages and safe back navigation (including when a screen is opened from Profile).
- **Home catalog** — live API data, category chips, 300 ms debounced search, sort sheet (featured, price low→high, price high→low, top rated, biggest discount), pagination, and explicit loading / empty / error-with-retry states.
- **Product details** — hero image, discount badge, rating and review count, price with compare-at, stock/color line, quantity stepper, favorite toggle, add-to-cart with toast feedback, and a safe back fallback.
- **Favorites** — persisted locally per device, with quick add-to-cart.
- **Cart** — locally persisted per device, quantity stepper, remove, subtotal / delivery / total, live badge on the bottom navigation bar, and an honest "Checkout is not available yet" notice instead of a dead button.
- **Profile** — Playfair heading, identity card (avatar with initial or photo, name, email), guest state with a full-width "Sign In" action, menu card (Orders, Notifications, Log out) with hairline separators, "Coming soon" feedback on unbuilt rows, and a confirmation dialog before signing out.
- **Dark mode** — instant whole-app light/dark switch in the home header, persisted locally, defaulting to light.
- **App identity** — custom Shopora icon for Android (adaptive + legacy) and web (favicon, 192/512 icons, maskable icons, manifest, title), Android label "Shopora".

---

## Tech stack

| Area | Choice |
| --- | --- |
| UI | Flutter, Material 3, custom design tokens, DM Sans + Playfair Display |
| State management | Cubit / `flutter_bloc` |
| Navigation | `go_router` (`StatefulShellRoute` bottom navigation) |
| Networking | `Dio` consuming a REST product API |
| Authentication | Firebase Auth + Google Sign-In |
| Local persistence | `SharedPreferences` (onboarding flag, favorites, cart snapshot, theme mode) |
| Dependency injection | `get_it` |
| Images | `cached_network_image` |
| Functional types | `fpdart` (`Either` for data results) |
| Architecture | Feature-first clean architecture (`data` / `domain` / `presentation` per feature) |
| Testing | `flutter_test` — unit, cubit, and widget tests |

---

## Architecture

The codebase is organized feature-first, with each feature owning its data, domain, and presentation layers:

```text
lib/
├── main.dart                     # Firebase, Google Sign-In, DI bootstrap, runApp
├── app/
│   ├── app.dart                  # MaterialApp.router, theme wiring, system overlay
│   ├── di/injection.dart         # get_it registrations, API base URL
│   └── routes/
│       ├── app_router.dart       # All routes + StatefulShellRoute branches
│       ├── main_shell.dart       # Bottom navigation shell
│       └── widgets/              # Shopora bottom navigation bar
├── core/
│   ├── constants/                # App-wide constants
│   ├── errors/                   # Failure types
│   ├── network/                  # ApiService (Dio wrapper)
│   ├── storage/                  # LocalStorageService (SharedPreferences)
│   ├── theme/                    # Colors, text styles, spacing, light/dark palettes, ThemeController
│   └── widgets/                  # Brand mark, buttons, text field, empty state, toast
└── features/
    ├── auth/                     # Firebase auth source, repo, cubit, sign-in/up UI
    ├── cart/                     # CartCubit + local snapshot codec, cart UI
    ├── catalog/                  # Product API, models, repos, cubits, home + details UI
    ├── favorites/                # FavoritesCubit, favorites UI
    ├── onboarding/               # Splash + welcome screens
    └── profile/                  # Profile screen, user card, menu card, sign-out dialog
assets/
├── fonts/                        # DM Sans + Playfair Display (OFL)
├── icon/shopora_icon.png         # Source app icon (1024 px)
└── images/welcome_accessories.jpg
docs/screenshots/                 # README screenshots
test/
├── core/theme/                   # Theme persistence tests
├── features/                     # Auth, cart, catalog, favorites tests
└── helpers/                      # Fakes and fixtures
```

---

## Getting started

### Prerequisites

- Flutter stable (built with Flutter 3.47 / Dart 3.12)
- Android Studio / Android SDK for the Android target (or Chrome for web)
- A Google Services config for Firebase Auth on Android

### Run

```bash
flutter pub get
flutter run
```

- **Firebase (Android):** `android/app/google-services.json` is required for Firebase Auth / Google Sign-In; a project config is committed for this demo — replace it with your own project's config (and register your signing SHA-1 for Google Sign-In) before shipping.
- **API base URL:** `baseUrl` in `lib/app/di/injection.dart` points to `https://accessories-eshop.runasp.net/api`. Change it there to target another backend.
- **Web:** `flutter run -d chrome` / `flutter build web --release` compiles the app; live Firebase auth on web additionally needs your Firebase web app options (the current setup targets Android).

### Build

```bash
flutter build apk --release   # → build/app/outputs/flutter-apk/app-release.apk
flutter build web --release   # → build/web/
```

> **Signing note:** the release build currently uses the Android debug signing keys (demo/personal use). Configure a proper release keystore before distributing.

### Tests

```bash
flutter analyze   # no issues
flutter test      # 37 tests: auth mapper, password policy, Cubits, cart codec, routing/widget states, theme persistence
```

---

## Demo

> **Placeholder links** — the demo APK and hosted web build are not published yet, so these links are intentionally marked as placeholders.

- **Demo APK:** `Placeholder — hosted APK link to be added`
- **Web demo:** `Placeholder — deployed web link to be added`

A local release build can be produced with the commands above. The release APK was installed on a Pixel 7 emulator and verified in the Android launcher (label **Shopora**, adaptive icon) and through first-launch onboarding → sign-in:

<img src="docs/screenshots/android-launcher.png" width="170" alt="Shopora app icon and label in the Android launcher">

---

## Notes & limitations

- **Checkout and order history are not implemented.** The Checkout button shows "Checkout is not available yet" and the Orders row shows "Coming soon" rather than pretending to work. Notifications is not implemented either (it shows "Coming soon"), and the unused Addresses row has been removed from the profile.
- **Favorites and cart are stored per device** (`SharedPreferences`), not synced to the signed-in account; they survive restarts but not clearing app data or switching devices.
- **Screenshots** were captured from the real app UI against the live product API. Auth-dependent states (signed-in profile, guest profile) were captured with a local fake auth identity, because real account credentials are not included.
- **Product data** comes from the live demo API; no mock catalog is bundled in the app.
- **Release signing** uses debug keys (see Build section), and the web target does not include deployed Firebase web credentials.

---

## License

Personal portfolio project. Fonts are licensed under the SIL Open Font License (see `assets/fonts/*-OFL.txt`).
