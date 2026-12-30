# Shopora

**Shopora** is a portfolio Flutter e-commerce app for considered accessories — bags, watches, and finishing touches. It pairs a warm editorial design with a live product API, guest browsing, a swipeable product gallery, related products, a local cash-on-delivery checkout demo, a derived order-status timeline, local in-app notifications, and a full light/dark theme.

![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?logo=dart&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit%20%2F%20flutter__bloc-17483E)
![Platform](https://img.shields.io/badge/Platform-Android%20%C2%B7%20Web-informational)

**Demo:** [Demo APK](https://drive.google.com/file/d/15S-kfwolv4fpfu_ZyfrsIiw1QOkkvzEt/view?usp=drivesdk) · [Web demo](https://shopora-mohamed-85ba.vercel.app/)

## Screenshots

<table>
  <tr>
    <td align="center" width="25%"><img src="docs/screenshots/welcome.png" width="200" alt="Welcome screen"><br><sub><b>Welcome</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/sign-in.png" width="200" alt="Sign in screen"><br><sub><b>Sign in</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/home.png" width="200" alt="Home screen"><br><sub><b>Home</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/profile-guest.png" width="200" alt="Profile screen, guest"><br><sub><b>Profile (guest)</b></sub></td>
  </tr>
  <tr>
    <td align="center" width="25%"><img src="docs/screenshots/details-gallery.png" width="200" alt="Product details gallery"><br><sub><b>Product gallery</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/related-products.png" width="200" alt="Related products"><br><sub><b>Related products</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/favorites.png" width="200" alt="Favorites screen"><br><sub><b>Favorites</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/cart.png" width="200" alt="Cart screen"><br><sub><b>Cart</b></sub></td>
  </tr>
  <tr>
    <td align="center" width="25%"><img src="docs/screenshots/checkout.png" width="200" alt="Checkout screen"><br><sub><b>Checkout</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/orders.png" width="200" alt="Orders screen"><br><sub><b>Orders</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/order-timeline.png" width="200" alt="Order status timeline"><br><sub><b>Order timeline</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/notifications.png" width="200" alt="Notifications inbox"><br><sub><b>Notifications</b></sub></td>
  </tr>
</table>

Dark mode — toggled from the Home header and restored on the next launch:

<table>
  <tr>
    <td align="center" width="25%"><img src="docs/screenshots/dark-home.png" width="200" alt="Dark home screen"><br><sub><b>Dark home</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/dark-product-details.png" width="200" alt="Dark product details"><br><sub><b>Dark product details</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/dark-cart.png" width="200" alt="Dark cart screen"><br><sub><b>Dark cart</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/dark-profile.png" width="200" alt="Dark profile screen"><br><sub><b>Dark profile</b></sub></td>
  </tr>
</table>

## Features

- **Onboarding & guest browsing** — brand-led welcome once on first launch; browsing, search, filters, sorting, product details, and dark mode work without an account.
- **Authentication** — email/password sign-in and sign-up, password reset, and Google Sign-In (native on Android, Firebase popup on web); gated actions prompt sign-in without replaying the pending action.
- **Home catalog** — live API data, category chips, debounced search, sorting, pagination, and loading / empty / error-with-retry states.
- **Product details** — swipeable image gallery with dot indicators and discount badge, rating, stock/color info, quantity stepper, favorite toggle, add-to-cart, and a related-products row.
- **Favorites & cart** — saved on the device, with quick add-to-cart, quantity controls, totals, and live navigation badges; guests see sign-in empty states.
- **Checkout & orders** — local cash-on-delivery demo checkout, saved orders listed newest first, and an order-details timeline derived from order age.
- **Notifications** — local in-app inbox with unread indicators; placing an order adds an unread entry, and tapping one marks it read.
- **Profile & dark mode** — signed-in and guest states, sign-out confirmation, and an instant whole-app light/dark switch persisted across launches.
- **App identity** — custom Shopora icon for Android and web, Android launcher label, and web manifest/favicon.

## Tech stack

| Area | Choice |
| --- | --- |
| UI | Flutter, Material 3, custom design tokens, DM Sans + Playfair Display |
| State management | Cubit / `flutter_bloc` |
| Navigation | `go_router` (`StatefulShellRoute` bottom navigation) |
| Networking | `Dio` consuming a REST product API |
| Authentication | Firebase Auth + Google Sign-In (native on Android, Firebase popup on web) |
| Local persistence | `SharedPreferences` (onboarding, favorites, cart, theme, orders, notifications) |
| Dependency injection | `get_it` |
| Images | `cached_network_image` |
| Functional types | `fpdart` (`Either` for data results) |
| Architecture | Feature-first clean architecture (`data` / `domain` / `presentation` per feature) |
| Testing | `flutter_test` — unit, cubit, and widget tests (82) |

## Architecture

The codebase is feature-first: each feature owns its data, domain, and presentation layers, while `app/` holds bootstrap, dependency injection, and routing, and `core/` holds shared theme, storage, network, and widget utilities.

```text
lib/
├── app/
├── core/
└── features/
    ├── auth/
    ├── cart/
    ├── catalog/
    ├── favorites/
    ├── notifications/
    ├── onboarding/
    ├── orders/
    └── profile/
```

## Getting started

**Prerequisites:** Flutter stable (built with Flutter 3.47 / Dart 3.12) and Android Studio/Android SDK or Chrome.

```bash
flutter pub get
flutter run
flutter build apk --release   # build/app/outputs/flutter-apk/app-release.apk
flutter build web --release   # build/web/
flutter analyze
flutter test                  # 82 tests
```

- **API:** the base URL in `lib/app/di/injection.dart` points to `https://accessories-eshop.runasp.net/api`; change it there to target another backend.
- **Firebase (Android):** `android/app/google-services.json` is required (a demo config is committed); replace it with your own project and register your signing SHA-1 for Google Sign-In.
- **Firebase (web):** the committed `firebaseWebOptions` target project `shopora-cd4d5`; in Firebase Console enable Email/Password and Google providers and authorize your serving domains.

## Notes & limitations

- **Checkout is a local cash-on-delivery demo:** placing an order stores it on this device; nothing is sent to a backend, no payment is processed, and no card fields are collected.
- **Order status is time-based:** stages (Placed 0–1h, Preparing 1–24h, On the way 24–48h, Delivered 48h+) are derived locally from order age as a demo, not fetched from a backend; stored orders are never mutated.
- **Notifications are in-app only:** placing an order adds a local inbox entry; there are no push/system notifications, background jobs, or delivery-status events.
- **Per-device storage:** favorites, cart, orders, and notifications stay on the device and are not synced to the account; clearing app data or switching devices loses them.
- **Debug signing:** Android release builds currently use debug signing keys; configure a proper release keystore before distributing.
- **Demo configuration:** product data comes from the live demo API, and the committed Android and web Firebase configs are for the portfolio demo and should be replaced before shipping.

## License

Personal portfolio project. Fonts are licensed under the SIL Open Font License (see `assets/fonts/*-OFL.txt`).
