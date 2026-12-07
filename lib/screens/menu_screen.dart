import 'package:flutter/material.dart';
import '../models/coffee_product.dart';
import '../theme/santorini_theme.dart';
import '../widgets/menu_product_tile.dart';

/// Searchable and filterable coffee & tea menu screen using ListView collections.
class MenuScreen extends StatefulWidget {
  final String selectedCategory;
  final Set<String> favoriteIds;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<CoffeeProduct> onOpenProduct;
  final ValueChanged<CoffeeProduct> onToggleFavorite;
  final ValueChanged<CoffeeProduct> onQuickAdd;

  const MenuScreen({
    super.key,
    required this.selectedCategory,
    required this.favoriteIds,
    required this.onCategoryChanged,
    required this.onOpenProduct,
    required this.onToggleFavorite,
    required this.onQuickAdd,
  });

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String query = _searchQuery.trim().toLowerCase();
    final List<String> displayCategories = SantoriniCatalog.categories
        .where((c) => c != 'ALL' && c != 'FAVORITES')
        .where((c) =>
            widget.selectedCategory == 'ALL' ||
            widget.selectedCategory == 'FAVORITES' ||
            widget.selectedCategory == c)
        .toList();

    final List<MapEntry<String, List<CoffeeProduct>>> grouped = [];
    for (final String cat in displayCategories) {
      final List<CoffeeProduct> items = SantoriniCatalog.products.where((p) {
        if (p.category != cat) return false;
        if (widget.selectedCategory == 'FAVORITES' &&
            !widget.favoriteIds.contains(p.id)) {
          return false;
        }
        if (query.isNotEmpty &&
            !p.name.toLowerCase().contains(query) &&
            !p.category.toLowerCase().contains(query)) {
          return false;
        }
        return true;
      }).toList();
      if (items.isNotEmpty) {
        grouped.add(MapEntry(cat, items));
      }
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: 'Search espresso, matcha, latte...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: SantoriniCatalog.categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final String category = SantoriniCatalog.categories[index];
              final bool isSelected = widget.selectedCategory == category;
              return ChoiceChip(
                label: Text(category),
                selected: isSelected,
                selectedColor: SantoriniTheme.primaryBlue,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : SantoriniTheme.primaryBlue,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
                onSelected: (_) => widget.onCategoryChanged(category),
              );
            },
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Tip: Tap to customize • Double-tap to favorite • Long-press to quick add',
              style: TextStyle(
                fontSize: 11.5,
                color: SantoriniTheme.textMuted,
              ),
            ),
          ),
        ),
        Expanded(
          child: grouped.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      widget.selectedCategory == 'FAVORITES'
                          ? 'No favorite drinks saved yet.\nDouble-tap any item or tap the heart icon to save it.'
                          : 'No beverages matched "$_searchQuery".',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: SantoriniTheme.textMuted,
                        fontSize: 14.5,
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                  itemCount: grouped.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, groupIndex) {
                    final String title = grouped[groupIndex].key;
                    final List<CoffeeProduct> items = grouped[groupIndex].value;
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w800,
                                    color: SantoriniTheme.primaryBlue,
                                  ),
                                ),
                                Text(
                                  '${items.length} items',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: SantoriniTheme.textMuted,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(
                              color: SantoriniTheme.primaryBlue,
                              thickness: 1.5,
                              height: 18,
                            ),
                            ...items.map(
                              (product) => MenuProductTile(
                                product: product,
                                isFavorite:
                                    widget.favoriteIds.contains(product.id),
                                onTap: () => widget.onOpenProduct(product),
                                onToggleFavorite: () =>
                                    widget.onToggleFavorite(product),
                                onQuickAdd: () => widget.onQuickAdd(product),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
