# Mini Catalog App

**English** | [Türkçe](docs/README.tr.md)

A small product catalog app built with Flutter as a learning project. It fetches products from a mock API, lets users browse and view product details, manage a shopping cart with quantities, and register or sign in with accounts stored locally on the device.

> This is an educational project. User accounts are stored on the device in plain text and are not meant for production use.

## Features

- **Product catalog**: Products are fetched from [WANTAPI](https://wantapi.com/products.php) and shown in a two-column grid.
- **Product details**: Image, name, tagline, description and price, with an "add to cart" action.
- **Shopping cart**: Increase or decrease quantities, remove items, and see the cart total update live.
- **Register and sign in**: Accounts are saved with `shared_preferences`. Each user is stored under its own key as JSON.
- **Session**: The signed-in user is remembered, and the home screen switches the sign-in icon to an account icon.
- **Account screen**: Profile card, menu list and sign out.
- **Dark warm theme**: All screens share the same orange and brown gradient design.

## Tech stack

| | |
|---|---|
| Framework | Flutter (Dart SDK `^3.14.0`) |
| HTTP | [`http`](https://pub.dev/packages/http) |
| Local storage | [`shared_preferences`](https://pub.dev/packages/shared_preferences) |
| UI | [`material_ui`](https://pub.dev/packages/material_ui) |

## Getting started

Requirements: Flutter SDK with Dart `3.14` or later.

```bash
git clone https://github.com/Ekinkaratas/mini-catalog-app.git
cd mini-catalog-app
flutter pub get
flutter run
```

After adding or updating packages, stop the app and run it again. Hot reload does not load new native plugins.

## Project structure

```
lib/
├── main.dart                     App entry point, opens HomeScreen
├── components/                   Reusable widgets
│   ├── auth_text_field.dart      Text field used on the sign-in and register screens
│   ├── cart_item_tile.dart       Cart row with quantity controls
│   └── product_card_tile.dart    Product card in the home grid
├── models/
│   ├── product_model.dart        API response and product models (fromJson / toJson)
│   └── user_model.dart           User model (name, email, password)
├── services/
│   ├── api_services.dart         Fetches products from the API
│   └── local_stroage_services.dart  Saves users and the current session
├── utils/
│   └── show_message.dart         Shared SnackBar helper
└── views/
    ├── home_screen.dart          Catalog grid, cart and account shortcuts
    ├── product_detail_screen.dart
    ├── cart_screen.dart
    ├── login_page.dart
    ├── register_page.dart
    └── account_screen.dart
```

## How data is stored

Each registered user is saved as a JSON string under the key `ls_user-<name>`:

```
ls_user-ekin     →  {"name":"ekin","email":"ekin@example.com","password":"..."}
ls_current_user  →  "ekin"
```

`ls_current_user` only holds the name of the signed-in user. The user's details are always read from their own key, so the data lives in one place.

The cart is kept in memory as a `Map<int, int>` (product id → quantity) and is shared between the home, detail and cart screens. It is cleared when the app closes.

## Known limitations

- Passwords are stored in plain text on the device.
- The cart is not saved between app launches.
- The search field on the home screen does not filter products yet.
- Checkout and the account menu items (except sign out) are placeholders.

## Roadmap

- [ ] Product search
- [ ] Persist the cart with `shared_preferences`
- [ ] Favorites
- [ ] Form validation with `TextFormField`
- [ ] Secure storage for credentials (`flutter_secure_storage`)

## Acknowledgements

Product data is provided by [WANTAPI](https://wantapi.com) for educational and testing purposes. Product names and trademarks belong to their respective owners.
