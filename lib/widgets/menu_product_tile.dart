import 'package:flutter/material.dart';
import '../models/coffee_product.dart';
import '../theme/santorini_theme.dart';
import 'santorini_asset_image.dart';

/// Interactive menu item tile supporting tap, double-tap favorite, and long-press quick add.
class MenuProductTile extends StatelessWidget {
  final CoffeeProduct product;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final VoidCallback onQuickAdd;

  const MenuProductTile({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
    required this.onQuickAdd,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      onDoubleTap: onToggleFavorite,
      onLongPress: onQuickAdd,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Row(
            children: [
              Stack(
                children: [
                  SantoriniAssetImage(
                    assetPath: product.imageAsset,
                    width: 52,
                    height: 52,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  if (product.isFeatured)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: SantoriniTheme.warmGold,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.star_rounded,
                          size: 11,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: SantoriniTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      product.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: SantoriniTheme.textMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.formattedPrice,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: SantoriniTheme.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Favorite (or double-tap row)',
                onPressed: onToggleFavorite,
                icon: Icon(
                  isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: isFavorite ? Colors.redAccent : SantoriniTheme.textMuted,
                ),
              ),
              IconButton(
                tooltip: 'Quick add (or long-press row)',
                onPressed: onQuickAdd,
                style: IconButton.styleFrom(
                  backgroundColor: SantoriniTheme.primaryBlue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(36, 36),
                ),
                icon: const Icon(Icons.add_rounded, size: 20),
              ),
            ],
          ),
        ),
    );
  }
}
