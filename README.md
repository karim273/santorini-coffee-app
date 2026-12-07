# Santorini Coffee Shop — Flutter Mobile App

Flutter mobile application transformed from the Santorini Coffee Shop website for the **Mobile Development Project**.

## Project Structure

- `pubspec.yaml` — Flutter configuration, `url_launcher` dependency, and `assets/images/` bundle.
- `lib/main.dart` — `SantoriniApp` (`StatelessWidget`) and `SantoriniMainShell` (`StatefulWidget`).
- `lib/theme/santorini_theme.dart` — Material 3 theme (`#192D48` primary blue, `#F6F1E7` beige background).
- `lib/models/` — `coffee_product.dart`, `cart_item.dart`, `contact_message.dart`.
- `lib/widgets/` — `santorini_asset_image.dart`, `featured_product_card.dart`, `menu_product_tile.dart`, `section_header.dart`, `testimonial_card.dart`.
- `lib/screens/` — `home_screen.dart`, `menu_screen.dart`, `product_detail_screen.dart`, `gallery_screen.dart`, `about_screen.dart`, `contact_screen.dart`, `cart_screen.dart`.
- `test/widget_test.dart` — Widget test covering tab navigation and `Navigator.push` / `Navigator.pop`.
- `docs/PROJECT_SPECIFICATION.md` — Project specification and navigation diagram.

## Setup & Running Locally

1. Ensure `assets/images/` contains your images (`logo.jpg`, `hero_bg.jpg`, `ph1.jpg`–`ph6.jpg`) matching the paths in `lib/models/coffee_product.dart` (the app also renders styled icon fallbacks if any image file is omitted).
2. Generate native platform runners (`android/`, `ios/`, etc.) and install dependencies:
   ```bash
   cd santorini_coffee_app
   flutter create .
   flutter pub get
   flutter test
   flutter run
   ```
