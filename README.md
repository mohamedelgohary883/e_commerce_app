# Shopora

**Shopora** is a portfolio Flutter e-commerce app for considered accessories — bags, watches, and finishing touches — built around a warm editorial design, a live product API, guest browsing, a swipeable product gallery, related products, a local cash-on-delivery checkout demo with a time-based order-status timeline and local in-app notifications, and a full light/dark theme system.

![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?logo=dart&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit%20%2F%20flutter__bloc-17483E)
![Platform](https://img.shields.io/badge/Platform-Android%20%C2%B7%20Web-informational)

---

## Screenshots

Real UI captured on an Android emulator against the live product API. Signed-in, guest, checkout, and order states were captured with a local test auth identity and local demo orders (not a real account or backend order). Notifications are local in-app records created by placing a local order, and the order timeline uses a local demo order aged about 30 hours so the "On the way" stage is visible without waiting.

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/welcome.png" width="240" alt="Welcome screen"><br><sub><b>Welcome</b> — onboarding; Get Started opens Home as guest</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/sign-in.png" width="240" alt="Sign in screen"><br><sub><b>Sign in</b> — email/password, Google, Continue as guest</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/home.png" width="240" alt="Home screen"><br><sub><b>Home</b> — search, chips, editorial banner, catalog</sub></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/product-details.png" width="240" alt="Product details screen"><br><sub><b>Product details</b> — rating, pricing, quantity, add to cart</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/favorites.png" width="240" alt="Favorites screen"><br><sub><b>Favorites</b> — saved on the device</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/cart.png" width="240" alt="Cart screen"><br><sub><b>Cart</b> — quantities, totals, Checkout button</sub></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/checkout.png" width="240" alt="Checkout screen"><br><sub><b>Checkout</b> — order summary, delivery form, Cash on delivery</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/orders.png" width="240" alt="Orders screen"><br><sub><b>Orders</b> — saved locally per device, newest first</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/profile.png" width="240" alt="Profile screen, signed in"><br><sub><b>Profile</b> — signed-in card, Orders, Log out</sub></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/profile-guest.png" width="240" alt="Profile screen, guest"><br><sub><b>Profile (guest)</b> — Guest shopper with Sign In, no Log out</sub></td>
    <td width="33%"></td>
    <td width="33%"></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/details-gallery.png" width="240" alt="Product details gallery"><br><sub><b>Product gallery</b> — swipeable images, dot indicators, discount badge</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/related-products.png" width="240" alt="Related products row"><br><sub><b>Related products</b> — “You may also like” compact cards</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/order-timeline.png" width="240" alt="Order status timeline"><br><sub><b>Order timeline</b> — local time-based stages on Order details</sub></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/orders-status.png" width="240" alt="Orders list with derived status chip"><br><sub><b>Orders</b> — derived status chip on each local order</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/notifications.png" width="240" alt="Notifications inbox"><br><sub><b>Notifications</b> — local in-app order alerts with unread dot</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/profile-unread.png" width="240" alt="Profile with unread notification dot"><br><sub><b>Profile</b> — unread dot beside Notifications</sub></td>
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
  <tr>
    <td align="center" width="25%"><img src="docs/screenshots/dark-order-timeline.png" width="220" alt="Dark order timeline"><br><sub><b>Dark order timeline</b></sub></td>
    <td align="center" width="25%"><img src="docs/screenshots/dark-notifications.png" width="220" alt="Dark notifications"><br><sub><b>Dark notifications</b></sub></td>
    <td width="25%"></td>
    <td width="25%"></td>
  </tr>
</table>

The dark palette is token-driven (`#121613` background, `#1C211E` surfaces, `#F2EEE4` primary ink, `#C7C2B6` secondary ink for clear legibility, `#0F766E` primary actions, `#9FD4C4` accents) — no screen-level hard-coded colors. Product imagery is intentionally left untouched.

---

## Features

- **Onboarding & splash** — brand-led welcome screen with a single clear "Get Started" action (no skip), shown once and remembered on the device. Get Started opens Home as a guest; returning verified accounts land on Home signed in, and everyone else browses as a guest without a forced sign-in prompt on launch.
- **Guest browsing & authentication** — guests can browse Home, search, filter, sort, open product details, and toggle dark mode. Add to cart, favorite toggles, Checkout, and Orders show a Shopora-styled "Sign in to continue" sheet (Sign In / Cancel); signing in returns to the same screen, and the pending action is not replayed automatically. Email/password sign-in and sign-up, password reset, and Google Sign-In use Firebase Auth with friendly mapped error messages; the sign-in screen also has a subtle "Continue as guest" link back to Home. Android uses native Google Sign-In; web initializes Firebase from the committed web app options and uses Firebase's Google popup (`signInWithPopup`), which requires the Google provider and an authorized domain in the Firebase console. Guest Profile shows "Guest shopper" with a Sign In button and no Log out, while guest Cart/Favorites tabs show honest sign-in empty states instead of dead screens.
- **Home catalog** — live API data, category chips, 300 ms debounced search, sort sheet (featured, price low→high, price high→low, top rated, biggest discount), pagination, and explicit loading / empty / error-with-retry states. Subtle motion: a one-time staggered fade/slide product grid on first load, animated category chip selection, and a gentle banner fade-in.
- **Product details** — swipeable gallery built from the API's `productPictures` (deduped, cover-first, falling back to `coverPictureUrl` and the existing placeholder), dot indicators only when there are multiple images, discount badge, rating and review count, price with compare-at, stock/color line, quantity stepper, favorite toggle, add-to-cart with toast feedback, and a safe back fallback. A "You may also like" row below the details shows up to 10 smaller product cards from the loaded catalog that share at least one category with the current product (excluding itself), opens that product's details on tap, and hides when the catalog is not loaded or there are no matches; related-card `+`/heart actions use the same guest gating as elsewhere. The `+` add-to-cart control gives a small scale bounce, and the heart pops when toggled; all motion respects the platform's reduce-motion setting.
- **Favorites** — persisted locally per device (never wiped by signing in), with quick add-to-cart; guests see a Sign In empty state.
- **Cart** — persisted locally per device (never wiped by signing in), quantity stepper, remove, subtotal / delivery / total, and a live badge on the bottom navigation bar that pops when the count changes; guests see a Sign In empty state.
- **Checkout & orders** — signed-in Checkout shows line items with thumbnails, Subtotal, Delivery (Free), and Total; delivery form with Full name (prefilled from the Firebase display name), Phone, City, and Address validated inline; payment is **Cash on delivery** only (no card fields). Placing an order saves it locally under `shopora_orders_v1` with a readable timestamp code (`SHP-YYYYMMDD-XXXX`), clears the cart, adds a local in-app notification, and shows an "Order placed" confirmation. The Orders screen (Profile → Orders, signed in) lists saved orders newest first with code, date, item count, total, and a locally derived status chip, and opens full order details (items, totals, delivery info) with a four-stage status timeline: Placed (0–1h), Preparing (1–24h), On the way (24–48h), Delivered (48h+). Stored orders are never mutated for status; the stage is computed from order age as a local demo, not fetched from a backend.
- **Notifications** — a local in-app inbox (Profile → Notifications) persisted under `shopora_notifications_v1`. Placing an order adds an unread entry titled `Order SHP-… placed` with the order total and cash-on-delivery line; entries are listed newest first with a mint bell icon, relative time, and an unread dot. Tapping an entry marks it read, the Profile Notifications row shows a pine unread dot while any unread entry exists, and an empty inbox shows an honest empty state. Notifications are in-app only on this device: no push/OS notifications, no new package, and no delivery-status events.
- **Profile** — Playfair heading, identity card (avatar with initial or photo, name, email), guest state with a full-width "Sign In" action, menu card (Orders, Notifications, Log out when signed in) with hairline separators and an unread dot beside Notifications, and a confirmation dialog before signing out (returning to guest Home).
- **Dark mode** — instant whole-app light/dark switch in the home header, persisted locally, defaulting to light.
- **App identity** — custom Shopora icon for Android (adaptive + legacy) and web (favicon, 192/512 icons, maskable icons, manifest, title), Android label "Shopora".
- **Web Firebase config** — Android keeps default `Firebase.initializeApp()` with `google-services.json`; on web (`kIsWeb`) the app initializes Firebase with the committed `firebaseWebOptions` for project `shopora-cd4d5` in `lib/app/firebase_options.dart`. `flutter build web --release` builds the web target.

---

## Tech stack

| Area | Choice |
| --- | --- |
| UI | Flutter, Material 3, custom design tokens, DM Sans + Playfair Display |
| State management | Cubit / `flutter_bloc` |
| Navigation | `go_router` (`StatefulShellRoute` bottom navigation) |
| Networking | `Dio` consuming a REST product API |
| Authentication | Firebase Auth + Google Sign-In (native on Android; Firebase popup on web) |
| Local persistence | `SharedPreferences` (onboarding flag, favorites, cart snapshot, theme mode, local orders under `shopora_orders_v1`, local notifications under `shopora_notifications_v1`) |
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
├── main.dart                     # Firebase init (web options / native default), Google Sign-In setup, DI bootstrap, runApp
├── app/
│   ├── app.dart                  # MaterialApp.router, theme wiring, system overlay, NotificationsCubit provider
│   ├── firebase_options.dart     # Committed Firebase web app options (shopora-cd4d5)
│   ├── di/injection.dart         # get_it registrations, API base URL
│   └── routes/
│       ├── app_router.dart       # All routes + StatefulShellRoute branches
│       ├── main_shell.dart       # Bottom navigation shell
│       └── widgets/              # Shopora bottom navigation bar
├── core/
│   ├── constants/                # App-wide constants
│   ├── errors/                   # Failure types
│   ├── network/                  # ApiService (Dio wrapper)
│   ├── storage/                  # LocalStorageService (SharedPreferences, incl. orders + notifications keys)
│   ├── theme/                    # Colors, text styles, spacing, light/dark palettes, ThemeController
│   ├── utils/                    # Reduce-motion helper
│   └── widgets/                  # Brand mark, buttons, text field, empty state, page header, toast
└── features/
    ├── auth/                     # Firebase auth source, Google web/native service, repo, cubit, session gate/prompt, sign-in/up UI
    ├── cart/                     # CartCubit + local snapshot codec, cart UI
    ├── catalog/                  # Product API, models (gallery pictures), repos, cubits, home + details UI, related row
    ├── favorites/                # FavoritesCubit, favorites UI
    ├── notifications/            # Local in-app inbox: model, codec, cubit, screen, card, relative time
    ├── onboarding/               # Splash + welcome screens
    ├── orders/                   # Local order model/codec, derived status, OrdersCubit, checkout, success, list, details, timeline
    └── profile/                  # Profile screen, user card, menu card (unread dot), sign-out dialog
assets/
├── fonts/                        # DM Sans + Playfair Display (OFL)
├── icon/shopora_icon.png         # Source app icon (1024 px)
└── images/welcome_accessories.jpg
docs/screenshots/                 # README screenshots
test/
├── core/theme/                   # Theme persistence tests
├── core/storage/                 # Storage key tests (orders, notifications)
├── features/                     # Auth, guest gating, cart, catalog (gallery/related), checkout, orders (derived status), notifications, favorites tests
└── helpers/                      # Fakes and fixtures
```

---

## Getting started

### Prerequisites

- Flutter stable (built with Flutter 3.47 / Dart 3.12)
- Android Studio / Android SDK for the Android target (or Chrome for web)
- A Google Services config for Firebase Auth on Android; for web auth, enable providers and authorized domains in the Firebase console

### Run

```bash
flutter pub get
flutter run
```

- **Firebase (Android):** `android/app/google-services.json` is required for Firebase Auth / Google Sign-In; a project config is committed for this demo — replace it with your own project's config (and register your signing SHA-1 for Google Sign-In) before shipping.
- **API base URL:** `baseUrl` in `lib/app/di/injection.dart` points to `https://accessories-eshop.runasp.net/api`. Change it there to target another backend.
- **Firebase (web):** `flutter run -d chrome` / `flutter build web --release` initialize Firebase with `firebaseWebOptions` in `lib/app/firebase_options.dart` (project `shopora-cd4d5`). For live web sign-in, open Firebase Console → Authentication → Sign-in method and enable **Email/Password** and **Google**; then under Authentication → Settings → Authorized domains add every domain that serves the app (for example `localhost` and your deployed domain). Google sign-in uses `FirebaseAuth.signInWithPopup` and maps popup-blocked, unauthorized-domain, and popup-canceled errors to friendly messages; Android still uses `google-services.json` and native Google Sign-In.

### Build

```bash
flutter build apk --release   # → build/app/outputs/flutter-apk/app-release.apk
flutter build web --release   # → build/web/
```

> **Signing note:** the release build currently uses the Android debug signing keys (demo/personal use). Configure a proper release keystore before distributing.

### Tests

```bash
flutter analyze   # no issues
flutter test      # 82 tests: auth mapper, password policy, Cubits, guest gating/prompt, gallery parsing/fallback, related-product selection, order codec/status boundaries, checkout validation, notification codec/cubit/screen and order-placement notification, storage keys, routing/widget states, theme persistence
```

---

## Demo


- **Demo APK:** [shopora-1.0.0.apk](https://drive.google.com/file/d/15S-kfwolv4fpfu_ZyfrsIiw1QOkkvzEt/view?usp=drivesdk)
- **Web demo:** [shopora-mohamed-85ba.vercel.app](https://shopora-mohamed-85ba.vercel.app/)

A local release build can be produced with the commands above. The release APK was installed on a Pixel 7 emulator and verified in the Android launcher (label **Shopora**, adaptive icon) and through first-launch onboarding → guest browsing / sign-in → local checkout. The latest QA pass on the same emulator against the live product API verified the gallery swipe and dots, related-product tap-through and back, the derived timeline on order details, and the local notification created by placing an order, in light and dark themes.

<img src="docs/screenshots/android-launcher.png" width="170" alt="Shopora app icon and label in the Android launcher">

---

## Notes & limitations

- **Checkout is a local cash-on-delivery demo, not a real payment or fulfillment flow.** "Place order" writes the order to this device only (`SharedPreferences`, key `shopora_orders_v1`); nothing is sent to a backend, no payment is processed, and no card fields are collected. Order status shown in the list and timeline is **derived locally from order age** — Placed (0–1h), Preparing (1–24h), On the way (24–48h), Delivered (48h+) — as a time-based local demo; stored orders are not mutated, no real fulfillment events occur, and clearing app data or switching devices loses the orders.
- **Notifications are in-app only.** Entries are created locally when a local order is placed and shown in the Profile → Notifications inbox; there are no push notifications, system notifications, background jobs, or delivery-status updates, and no notification permission is requested. Clearing app data removes them.
- **Guest browsing** — browsing Home, search, filters, sorting, product details, and dark mode needs no account. Add to cart, favorites, Checkout, and Orders prompt for sign-in; pending actions are not replayed automatically after sign-in. Notifications is now a local in-app inbox instead of a "Coming soon" placeholder, and the unused Addresses row has been removed from the profile.
- **Favorites, cart, orders, and notifications are stored per device** (`SharedPreferences`; notifications under `shopora_notifications_v1`), not synced to the signed-in account; they survive restarts and are not wiped by signing in, but they do not survive clearing app data or switching devices.
- **Screenshots** were captured from the real app UI against the live product API. Auth-dependent states (signed-in/guest profile, checkout, orders, notifications) were captured with a local test auth identity and locally placed/seeded demo orders, because real account credentials and a live order backend are not included. The timeline screenshot uses a seeded local order aged about 30 hours; later stages are covered by unit tests and are not shown in the screenshots.
- **Product data** comes from the live demo API; no mock catalog is bundled in the app. At the time of QA the list endpoint returned `productPictures: null`, so gallery images come from the product-details fetch (with cover fallback); related products use the catalog already loaded in the app.
- **Release signing and Firebase config:** Android release builds use debug signing keys (see Build section). The committed `firebaseWebOptions` in `lib/app/firebase_options.dart` are the public web app settings for demo project `shopora-cd4d5`; replace them (and the Android `google-services.json`) with your own Firebase project before shipping.

---

## License

Personal portfolio project. Fonts are licensed under the SIL Open Font License (see `assets/fonts/*-OFL.txt`).
