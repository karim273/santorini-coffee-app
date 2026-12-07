# Santorini Coffee Shop — Mobile Development Project Specification

## 1. Project Overview
The **Santorini Coffee Shop** mobile application transforms the café's static multi-page web presence into a native cross-platform **Flutter** mobile application. Inspired by Greek island aesthetics (deep Aegean blue `#192D48`, warm gold `#C89B63`, and beige `#F6F1E7`), the app lets customers browse all beverage categories in Tunisian Dinars (`TND`), customize drinks, manage favorites and an order bag, view the café gallery and reviews, and contact or navigate to the café in Sfax, Tunisia.

## 2. Problem Statement & Proposed Solution
- **Problem**: The original HTML/CSS/JS website requires full page reloads between Home, Gallery, and Contact, lacks interactive drink customization or ordering, and does not provide native mobile gestures or one-tap phone/email/map actions.
- **Solution**: A modular Flutter application built with `StatelessWidget` and `StatefulWidget` components, `IndexedStack` bottom navigation across five primary views (`Home`, `Menu`, `Gallery`, `About`, `Contact`), explicit `Navigator.push` / `Navigator.pop` flows with typed model passing (`CoffeeProduct` -> `ProductDetailScreen` -> `CartItem`), rich touch gestures (`GestureDetector`, `InkWell`, `Dismissible`), and `url_launcher` integration.

## 3. Target Users
- **Daily Café Regulars** in Sfax ordering espresso, cappuccino, or signature Santorini blends ahead of arrival.
- **Tourists & First-Time Visitors** looking up opening hours, café ambiance photos, customer reviews, and GPS directions.
- **Event & Catering Inquiries** contacting the café directly via form, phone, or email.

## 4. Functional Requirements & Data Models
- **`CoffeeProduct`** (`lib/models/coffee_product.dart`): `id`, `name`, `category`, `priceTnd`, `description`, `imageAsset`, `isFeatured`.
- **`CartItem`** (`lib/models/cart_item.dart`): `product`, `size` (`DrinkSize`: Small/Medium/Large), `extraShot`, `oatMilkUpgrade`, `icedPreparation`, `notes`, `quantity`, computed `unitPrice` and `totalPrice`.
- **`ContactMessage`** (`lib/models/contact_message.dart`): `fullName`, `email`, `phone`, `subject`, `message`, `subscribeToOffers`, `submittedAt`.
- **Interactive Capabilities**:
  - Live menu search (`TextField`) and category/favorites chip filtering (`ChoiceChip`).
  - Double-tap to favorite and long-press to quick-add in `MenuScreen`.
  - Tap-to-preview, double-tap to like, long-press for caption, and horizontal swipe inside the `GalleryScreen` lightbox.
  - Swipe-to-remove (`Dismissible`) and pickup/dine-in `RadioListTile` selection in `CartScreen`.
  - Direct phone (`tel:`), email (`mailto:`), and map (`https://maps.google.com/...`) launching via `url_launcher` in `ContactScreen`.

## 5. Application Structure & Navigation Map

```mermaid
flowchart TD
    Main["SantoriniMainShell (Bottom Navigation + AppBar Bag)"]
    Home["HomeScreen (Hero, Categories, Featured, Popular)"]
    Menu["MenuScreen (Search, Chips, ListView)"]
    Gallery["GalleryScreen (GridView + Testimonials)"]
    About["AboutScreen (Story, Atmosphere, Mission)"]
    Contact["ContactScreen (url_launcher + Inquiry Form)"]
    Detail["ProductDetailScreen (Radio Size, Checkbox Add-ons, Notes)"]
    Cart["CartScreen (Dismissible List, Radio Pickup/Dine-In)"]

    Main --> Home
    Main --> Menu
    Main --> Gallery
    Main --> About
    Main --> Contact

    Home -- "Navigator.push(CoffeeProduct)" --> Detail
    Menu -- "Navigator.push(CoffeeProduct)" --> Detail
    Detail -- "Navigator.pop(CartItem)" --> Main
    Main -- "Navigator.push(List<CartItem>)" --> Cart
    Cart -- "Navigator.pop(confirmation)" --> Main
```
