# Santorini Coffee Shop - Flutter Mobile App

A cross-platform Flutter application based on the Santorini Coffee Shop experience. The app combines café discovery with an interactive menu, product customization, favorites, an order bag, gallery, café information, contact actions, and an inquiry form.

## Submission Deliverables

- [Application Requirements Specification (PDF)](docs/Application_Requirements_Specification.pdf)
- [Application Presentation Report (PDF)](docs/Application_Presentation_Report.pdf)
- [AI Usage Report (PDF)](docs/AI_Usage_Report.pdf)
- [Project specification source](docs/PROJECT_SPECIFICATION.md)

## Application Features

- Bottom-navigation screens for Home, Menu, Gallery, About, and Contact.
- Menu search and category/favorites filtering.
- Drink size, extra-shot, oat-milk, iced-preparation, and notes customization.
- Favorites and shared order-bag state.
- Swipe-to-remove cart items and pickup/dine-in selection.
- Gallery images and customer testimonials.
- Embedded Santorini Coffee Lounge map and external "Open in Maps" action.
- Direct phone, email, and map actions with `url_launcher`.
- Validated inquiry form feedback.
- Bundled assets with styled fallbacks when an image is unavailable.

## Project Structure

- `lib/main.dart` - application entry point, theme setup, bottom navigation, and shared state.
- `lib/models/` - `CoffeeProduct`, `CartItem`, and `ContactMessage` data models.
- `lib/screens/` - Home, Menu, Product Detail, Gallery, About, Contact, and Cart screens.
- `lib/widgets/` - reusable cards, product tiles, section headers, testimonials, and asset rendering.
- `lib/theme/santorini_theme.dart` - Material 3 Santorini color theme.
- `test/widget_test.dart` - widget test for navigation and ordering behavior.
- `assets/images/` - bundled logo, hero, and café/menu images.
- `docs/` - specification and PDF submission reports.

## Requirements

- Flutter SDK 3.x
- Dart 3.2 or newer
- Chrome or an installed Flutter-supported mobile/desktop target

## Setup and Running

```bash
flutter pub get
flutter test
flutter run
```

To run as a web application:

```bash
flutter run -d chrome
```

## Testing

Run the automated widget test:

```bash
flutter test
```

The test covers primary tab navigation, menu navigation, drink customization, bag addition and confirmation, and Gallery/About/Contact routes.
