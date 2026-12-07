import 'package:flutter/material.dart';
import '../models/coffee_product.dart';
import '../theme/santorini_theme.dart';
import '../widgets/featured_product_card.dart';
import '../widgets/santorini_asset_image.dart';
import '../widgets/section_header.dart';

/// Landing screen featuring hero banner, category shortcuts, featured drinks, and popular picks.
class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onSwitchTab;
  final ValueChanged<String> onSelectCategory;
  final ValueChanged<CoffeeProduct> onOpenProduct;
  final ValueChanged<CoffeeProduct> onQuickAdd;

  const HomeScreen({
    super.key,
    required this.onSwitchTab,
    required this.onSelectCategory,
    required this.onOpenProduct,
    required this.onQuickAdd,
  });

  CoffeeProduct _findProduct(String id) {
    return SantoriniCatalog.products.firstWhere(
      (p) => p.id == id,
      orElse: () => SantoriniCatalog.products.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> quickCategories = SantoriniCatalog.categories
        .where((c) => c != 'ALL' && c != 'FAVORITES')
        .toList();
    final List<CoffeeProduct> popularProducts = [
      _findProduct('coffee-santorini'),
      _findProduct('milk-cappuccino'),
      _findProduct('cocktail-frappe'),
      _findProduct('tea-matcha'),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        // Hero Banner using Stack + Image.asset + Column + Row
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              const Positioned.fill(
                child: SantoriniAssetImage(
                  assetPath: 'assets/images/hero_bg.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      SantoriniTheme.primaryDark.withValues(alpha: 0.85),
                      SantoriniTheme.primaryBlue.withValues(alpha: 0.72),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: SantoriniAssetImage(
                            assetPath: 'assets/images/logo.png',
                            width: 56,
                            height: 56,
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'AEGEAN CRAFT COFFEE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Welcome to Santorini Coffee',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Premium coffee and tea inspired by the beauty of Greek islands',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => onSwitchTab(1),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: SantoriniTheme.primaryBlue,
                            ),
                            child: const Text('View Menu'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => onSwitchTab(4),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white70),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              'Visit Us',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SectionHeader(
          title: 'Quick Categories',
          actionLabel: 'See all',
          onActionPressed: () => onSwitchTab(1),
        ),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: quickCategories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final String category = quickCategories[index];
              return ActionChip(
                label: Text(
                  category,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: SantoriniTheme.primaryBlue,
                  ),
                ),
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: SantoriniTheme.primaryBlue.withValues(alpha: 0.15),
                ),
                onPressed: () => onSelectCategory(category),
              );
            },
          ),
        ),

        const SectionHeader(title: 'Featured Products'),
        SizedBox(
          height: 175,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: SantoriniCatalog.featuredHighlights.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final FeaturedHighlight highlight =
                  SantoriniCatalog.featuredHighlights[index];
              return FeaturedProductCard(
                highlight: highlight,
                onTap: () => onOpenProduct(_findProduct(highlight.linkedProductId)),
              );
            },
          ),
        ),

        SectionHeader(
          title: 'Popular Sips',
          actionLabel: 'Full Menu',
          onActionPressed: () => onSwitchTab(1),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: popularProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.25,
          ),
          itemBuilder: (context, index) {
            final CoffeeProduct item = popularProducts[index];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onOpenProduct(item),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.category,
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: SantoriniTheme.textMuted,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: SantoriniTheme.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item.formattedPrice,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: SantoriniTheme.primaryBlue,
                            ),
                          ),
                          InkWell(
                            onTap: () => onQuickAdd(item),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: SantoriniTheme.primaryBlue,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
