import 'package:flutter/material.dart';
import 'models/cart_item.dart';
import 'models/coffee_product.dart';
import 'screens/about_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/gallery_screen.dart';
import 'screens/home_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/product_detail_screen.dart';
import 'theme/santorini_theme.dart';
import 'widgets/santorini_asset_image.dart';

void main() {
  runApp(const SantoriniApp());
}

/// Root StatelessWidget configuring MaterialApp, theme, and shell screen.
class SantoriniApp extends StatelessWidget {
  const SantoriniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Santorini Coffee Shop',
      debugShowCheckedModeBanner: false,
      theme: SantoriniTheme.buildTheme(),
      home: const SantoriniMainShell(),
    );
  }
}

/// Primary StatefulWidget managing bottom-tab navigation, favorites, and cart state.
class SantoriniMainShell extends StatefulWidget {
  const SantoriniMainShell({super.key});

  @override
  State<SantoriniMainShell> createState() => _SantoriniMainShellState();
}

class _SantoriniMainShellState extends State<SantoriniMainShell> {
  int _currentTab = 0;
  String _selectedMenuCategory = 'ALL';
  final Set<String> _favoriteIds = <String>{};
  final List<CartItem> _cartItems = <CartItem>[];

  int get _totalBagCount => _cartItems.fold<int>(
        0,
        (sum, item) => sum + item.quantity,
      );

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _toggleFavorite(CoffeeProduct product) {
    setState(() {
      if (_favoriteIds.contains(product.id)) {
        _favoriteIds.remove(product.id);
        _showSnack('Removed ${product.name} from favorites');
      } else {
        _favoriteIds.add(product.id);
        _showSnack('Saved ${product.name} to favorites');
      }
    });
  }

  void _addCartItem(CartItem newItem) {
    setState(() {
      final int existingIndex = _cartItems.indexWhere(
        (item) =>
            item.product.id == newItem.product.id &&
            item.size == newItem.size &&
            item.extraShot == newItem.extraShot &&
            item.oatMilkUpgrade == newItem.oatMilkUpgrade &&
            item.icedPreparation == newItem.icedPreparation &&
            item.notes == newItem.notes,
      );
      if (existingIndex >= 0) {
        _cartItems[existingIndex].quantity += newItem.quantity;
      } else {
        _cartItems.add(newItem);
      }
    });
    _showSnack('Added ${newItem.quantity}x ${newItem.product.name} to bag');
  }

  void _quickAddProduct(CoffeeProduct product) {
    _addCartItem(
      CartItem(
        product: product,
        size: DrinkSize.small,
      ),
    );
  }

  Future<void> _openProductDetail(CoffeeProduct product) async {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final CartItem? configuredItem = await Navigator.push<CartItem>(
      context,
      MaterialPageRoute<CartItem>(
        builder: (_) => ProductDetailScreen(
          product: product,
          initialFavorite: _favoriteIds.contains(product.id),
          onToggleFavorite: _toggleFavorite,
        ),
      ),
    );
    if (configuredItem != null && mounted) {
      _addCartItem(configuredItem);
    }
  }

  Future<void> _openCart() async {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final String? confirmation = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (_) => CartScreen(
          items: _cartItems,
          onCartUpdated: () => setState(() {}),
        ),
      ),
    );
    if (confirmation != null && mounted) {
      _showSnack(confirmation);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(
        onSwitchTab: (index) => setState(() => _currentTab = index),
        onSelectCategory: (category) {
          setState(() {
            _selectedMenuCategory = category;
            _currentTab = 1;
          });
        },
        onOpenProduct: _openProductDetail,
        onQuickAdd: _quickAddProduct,
      ),
      MenuScreen(
        selectedCategory: _selectedMenuCategory,
        favoriteIds: _favoriteIds,
        onCategoryChanged: (category) =>
            setState(() => _selectedMenuCategory = category),
        onOpenProduct: _openProductDetail,
        onToggleFavorite: _toggleFavorite,
        onQuickAdd: _quickAddProduct,
      ),
      const GalleryScreen(),
      AboutScreen(
        onExploreMenu: () => setState(() => _currentTab = 1),
      ),
      const ContactScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            SantoriniAssetImage(
              assetPath: 'assets/images/logo.png',
              width: 34,
              height: 34,
              borderRadius: BorderRadius.circular(17),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Santorini Coffee',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
                Text(
                  'Sfax, Tunisia',
                  style: TextStyle(fontSize: 11.5, color: Colors.white70),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              tooltip: 'Open Order Bag',
              onPressed: _openCart,
              icon: Badge(
                isLabelVisible: _totalBagCount > 0,
                label: Text('$_totalBagCount'),
                backgroundColor: SantoriniTheme.warmGold,
                textColor: SantoriniTheme.primaryDark,
                child: const Icon(Icons.shopping_bag_outlined),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentTab,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTab,
        backgroundColor: Colors.white,
        indicatorColor: SantoriniTheme.softTint,
        onDestinationSelected: (int index) =>
            setState(() => _currentTab = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_cafe_outlined),
            selectedIcon: Icon(Icons.local_cafe_rounded),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library_rounded),
            label: 'Gallery',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline_rounded),
            selectedIcon: Icon(Icons.info_rounded),
            label: 'About',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon: Icon(Icons.chat_bubble_rounded),
            label: 'Contact',
          ),
        ],
      ),
    );
  }
}
