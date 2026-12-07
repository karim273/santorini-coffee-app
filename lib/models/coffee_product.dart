/// Represents a beverage item from the Santorini Coffee Shop menu.
class CoffeeProduct {
  final String id;
  final String name;
  final String category;
  final double priceTnd;
  final String description;
  final String imageAsset;
  final bool isFeatured;

  const CoffeeProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.priceTnd,
    required this.description,
    required this.imageAsset,
    this.isFeatured = false,
  });

  String get formattedPrice {
    final bool isWhole = priceTnd == priceTnd.roundToDouble();
    return '${isWhole ? priceTnd.toInt() : priceTnd.toStringAsFixed(1)} TND';
  }
}

/// Cup size options selected on the Product Detail screen.
enum DrinkSize {
  small('Small', 0.0),
  medium('Medium', 1.5),
  large('Large', 3.0);

  final String label;
  final double extraTnd;

  const DrinkSize(this.label, this.extraTnd);
}

/// Featured highlight card data on the Home screen.
class FeaturedHighlight {
  final String title;
  final String subtitle;
  final String imageAsset;
  final String linkedProductId;

  const FeaturedHighlight({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.linkedProductId,
  });
}

/// Gallery item displayed in the Gallery GridView.
class GalleryPhoto {
  final String title;
  final String subtitle;
  final String imageAsset;

  const GalleryPhoto({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
  });
}

/// Customer testimonial displayed on the Gallery screen.
class Testimonial {
  final String quote;
  final String author;

  const Testimonial({
    required this.quote,
    required this.author,
  });
}

/// Story section displayed in the About view.
class AboutSection {
  final String title;
  final String body;

  const AboutSection({
    required this.title,
    required this.body,
  });
}

/// Static catalog preserving all Santorini Coffee Shop content and pricing.
class SantoriniCatalog {
  static const String shopAddress = 'km 4 Rte Lafrane, Sfax\nSantorini, Tunisia';
  static const String shopPhone = '+216 71 123 456';
  static const String shopPhoneRaw = '+21671123456';
  static const String shopEmail = 'info@santorinicoffee.tn';
  static const String shopHours =
      'Monday-Friday: 7:00 AM - 11:00 PM\nSaturday-Sunday: 6:00 AM - 1:00 PM';
  static const String mapsUrl =
      'https://maps.google.com/?q=km+4+Rte+Lafrane,+Sfax,+Tunisia';
  static const String mapEmbedUrl =
      'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3277.640924333669!2d10.723107475548943!3d34.7646370728973!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x1301d30020cf33b9%3A0x73df5d828b546d46!2sSantorini%20coffee%20lounge!5e0!3m2!1sfr!2stn!4v1796636864545!5m2!1sfr!2stn';

  static const List<String> categories = [
    'ALL',
    'FAVORITES',
    'CLASSIC VERSION',
    'RICH TEA',
    'COFFEE',
    'WITH MILK',
    'COFFEE COCKTAILS',
    'LATTE',
  ];

  static const List<FeaturedHighlight> featuredHighlights = [
    FeaturedHighlight(
      title: 'Greek Coffee',
      subtitle: 'Traditional Greek coffee prepared in a briki',
      imageAsset: 'assets/images/logo.png',
      linkedProductId: 'coffee-turkish',
    ),
    FeaturedHighlight(
      title: 'Santorini Blend',
      subtitle: 'Our signature blend with notes of citrus and honey',
      imageAsset: 'assets/images/logo.png',
      linkedProductId: 'coffee-santorini',
    ),
    FeaturedHighlight(
      title: 'Island Tea',
      subtitle: 'Herbal tea infused with Mediterranean herbs',
      imageAsset: 'assets/images/logo.png',
      linkedProductId: 'tea-green',
    ),
  ];

  static const List<CoffeeProduct> products = [
    // CLASSIC VERSION
    CoffeeProduct(
      id: 'classic-espresso',
      name: 'ESPRESSO',
      category: 'CLASSIC VERSION',
      priceTnd: 3.0,
      description: 'Rich single-origin shot with velvety golden crema.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'classic-double-espresso',
      name: 'DOUBLE ESPRESSO',
      category: 'CLASSIC VERSION',
      priceTnd: 4.0,
      description: 'Bold double extraction for deep roasted aroma.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'classic-americano',
      name: 'AMERICANO',
      category: 'CLASSIC VERSION',
      priceTnd: 2.5,
      description: 'Espresso gently lengthened with hot filtered water.',
      imageAsset: 'assets/images/logo.png',
    ),

    // RICH TEA
    CoffeeProduct(
      id: 'tea-green',
      name: 'GREEN TEA',
      category: 'RICH TEA',
      priceTnd: 5.0,
      description: 'Refreshing herbal green tea infused with Mediterranean notes.',
      imageAsset: 'assets/images/logo.png',
      isFeatured: true,
    ),
    CoffeeProduct(
      id: 'tea-masala',
      name: 'MASALA TEA',
      category: 'RICH TEA',
      priceTnd: 15.0,
      description: 'Warm spiced black tea steeped with aromatic cardamom and cinnamon.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'tea-matcha',
      name: 'MATCHA',
      category: 'RICH TEA',
      priceTnd: 19.0,
      description: 'Ceremonial grade whisked green tea with smooth umami finish.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'tea-classic',
      name: 'TEA',
      category: 'RICH TEA',
      priceTnd: 4.0,
      description: 'Classic brewed house tea served hot.',
      imageAsset: 'assets/images/logo.png',
    ),

    // COFFEE
    CoffeeProduct(
      id: 'coffee-filter',
      name: 'FILTER COFFEE',
      category: 'COFFEE',
      priceTnd: 5.0,
      description: 'Clean pour-over brew highlighting floral and citrus notes.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'coffee-turkish',
      name: 'TURKISH COFFEE',
      category: 'COFFEE',
      priceTnd: 7.0,
      description: 'Traditional finely ground coffee simmered slowly in a briki.',
      imageAsset: 'assets/images/logo.png',
      isFeatured: true,
    ),
    CoffeeProduct(
      id: 'coffee-santorini',
      name: 'SANTORINI COFFEE',
      category: 'COFFEE',
      priceTnd: 10.0,
      description: 'Signature Santorini house blend with citrus and honey undertones.',
      imageAsset: 'assets/images/logo.png',
      isFeatured: true,
    ),

    // WITH MILK
    CoffeeProduct(
      id: 'milk-almond',
      name: 'ALMOND LATTE',
      category: 'WITH MILK',
      priceTnd: 7.0,
      description: 'Smooth espresso paired with steamed toasted almond milk.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'milk-oat',
      name: 'OAT LATTE',
      category: 'WITH MILK',
      priceTnd: 8.0,
      description: 'Creamy barista oat milk poured over a double ristretto.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'milk-soya',
      name: 'SOYA LATTE',
      category: 'WITH MILK',
      priceTnd: 12.0,
      description: 'Silky steamed soya milk balanced with rich house espresso.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'milk-cappuccino',
      name: 'CAPPUCCINO',
      category: 'WITH MILK',
      priceTnd: 2.5,
      description: 'Classic equal parts espresso, steamed milk, and thick microfoam.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'milk-cortado',
      name: 'CARTADO',
      category: 'WITH MILK',
      priceTnd: 2.6,
      description: 'Espresso cut with a touch of warm silky milk.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'milk-flat-white',
      name: 'FLAT WHITE',
      category: 'WITH MILK',
      priceTnd: 10.0,
      description: 'Velvety microfoam folded into an intense double espresso.',
      imageAsset: 'assets/images/logo.png',
    ),

    // COFFEE COCKTAILS
    CoffeeProduct(
      id: 'cocktail-white-mocha',
      name: 'WHITE MOCHA',
      category: 'COFFEE COCKTAILS',
      priceTnd: 26.0,
      description: 'Indulgent white chocolate blended with espresso and steamed milk.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'cocktail-frappe',
      name: 'FRAPPE',
      category: 'COFFEE COCKTAILS',
      priceTnd: 15.0,
      description: 'Greek-style chilled whipped iced coffee cocktail.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'cocktail-affogato',
      name: 'AFFOGATO',
      category: 'COFFEE COCKTAILS',
      priceTnd: 8.5,
      description: 'Hot espresso poured over a scoop of creamy vanilla gelato.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'cocktail-hot-chocolate',
      name: 'HOT CHOCOLATE',
      category: 'COFFEE COCKTAILS',
      priceTnd: 20.0,
      description: 'Rich melted dark cocoa finished with velvety steamed milk.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'cocktail-santorinis',
      name: "SANTORINI'S",
      category: 'COFFEE COCKTAILS',
      priceTnd: 30.0,
      description: 'Our luxury island signature iced & spiced coffee creation.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'cocktail-mocha',
      name: 'MOCHA',
      category: 'COFFEE COCKTAILS',
      priceTnd: 29.0,
      description: 'Artisan dark chocolate ganache combined with espresso and foam.',
      imageAsset: 'assets/images/logo.png',
    ),

    // LATTE
    CoffeeProduct(
      id: 'latte-coffee',
      name: 'COFFEE LATTE',
      category: 'LATTE',
      priceTnd: 3.0,
      description: 'Mellow espresso crowned with steamed milk and light foam.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'latte-salted-caramel',
      name: 'SALTED CARAMEL',
      category: 'LATTE',
      priceTnd: 6.0,
      description: 'Sweet buttery caramel with a pinch of sea salt and espresso.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'latte-caramel',
      name: 'CARAMEL LATTE',
      category: 'LATTE',
      priceTnd: 8.0,
      description: 'Smooth golden caramel drizzle folded into steamed milk.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'latte-vanilin',
      name: 'VANILIN LATTE',
      category: 'LATTE',
      priceTnd: 10.0,
      description: 'Fragrant vanilla bean infusion with creamy steamed milk.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'latte-chai',
      name: 'CHAI TEA LATTE',
      category: 'LATTE',
      priceTnd: 13.0,
      description: 'Aromatic spiced chai concentrate steamed with milk.',
      imageAsset: 'assets/images/logo.png',
    ),
    CoffeeProduct(
      id: 'latte-matcha',
      name: 'MATCHA LATTE',
      category: 'LATTE',
      priceTnd: 20.0,
      description: 'Stone-ground matcha whisked into silky steamed milk.',
      imageAsset: 'assets/images/logo.png',
    ),
  ];

  static const List<GalleryPhoto> galleryPhotos = [
    GalleryPhoto(
      title: 'Café Interior',
      subtitle: 'Warm Aegean hues & sunlit arches',
      imageAsset: 'assets/images/ph1.jpg',
    ),
    GalleryPhoto(
      title: 'Coffee Bar',
      subtitle: 'Handcrafted espresso & latte art',
      imageAsset: 'assets/images/ph2.jpg',
    ),
    GalleryPhoto(
      title: 'Pastry Display',
      subtitle: 'Fresh daily croissants & sweets',
      imageAsset: 'assets/images/ph3.jpg',
    ),
    GalleryPhoto(
      title: 'Coffee Beans',
      subtitle: 'Sustainably sourced single origins',
      imageAsset: 'assets/images/ph4.jpg',
    ),
    GalleryPhoto(
      title: 'Outdoor Seating',
      subtitle: 'Relaxed terrace in Sfax',
      imageAsset: 'assets/images/ph5.jpg',
    ),
    GalleryPhoto(
      title: 'Special Events',
      subtitle: 'Open mic nights & cupping sessions',
      imageAsset: 'assets/images/ph6.jpg',
    ),
  ];

  static const List<Testimonial> testimonials = [
    Testimonial(
      quote:
          'The Santorini Blend is absolutely amazing! I start every morning with a cup of their coffee. The atmosphere is so relaxing and the staff is incredibly friendly.',
      author: '- Hassen bouzayani, Regular Customer',
    ),
    Testimonial(
      quote:
          "I visited during my trip to Greece and stumbled upon this gem. The Greek coffee prepared in the traditional way brought back so many memories of my grandmother's kitchen.",
      author: '- Karim Ali, Traveler',
    ),
    Testimonial(
      quote:
          'The latte art here is incredible! Not only do they make great coffee, but they also make it look beautiful. Their seasonal drinks are always creative and delicious.',
      author: '- Ahmed zouari, Coffee Enthusiast',
    ),
  ];

  static const List<AboutSection> aboutSections = [
    AboutSection(
      title: 'Our Story',
      body:
          'Welcome to Santorini Coffee, a cozy haven nestled in the heart of the city, inspired by the breathtaking beauty of the Greek islands. Our journey began with a simple passion for exceptional coffee and a dream to create a space where people could escape the hustle and bustle of daily life.',
    ),
    AboutSection(
      title: 'Our Atmosphere',
      body:
          "Step into our café and be transported to the charming streets of Santorini. With warm hues reminiscent of sunsets over the Aegean Sea and comfortable seating arrangements, we've crafted an ambiance that invites relaxation and conversation. The gentle aroma of freshly roasted beans fills the air, creating an olfactory journey that complements our beverages perfectly.",
    ),
    AboutSection(
      title: 'What Makes Us Special',
      body:
          'At Santorini Coffee, we believe in the art of coffee-making. Our skilled baristas are trained in the craft of brewing the perfect cup, using premium beans sourced directly from sustainable farms. We offer an extensive selection of specialty coffees, artisan teas, and handcrafted beverages that cater to every palate. Beyond our drinks, we pride ourselves on fostering a sense of community, hosting regular events like open mic nights and coffee cupping sessions.',
    ),
  ];
}
