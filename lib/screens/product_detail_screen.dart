import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/coffee_product.dart';
import '../theme/santorini_theme.dart';
import '../widgets/santorini_asset_image.dart';

/// Detail & customization screen receiving a CoffeeProduct via Navigator.push
/// and returning a configured CartItem via Navigator.pop.
class ProductDetailScreen extends StatefulWidget {
  final CoffeeProduct product;
  final bool initialFavorite;
  final ValueChanged<CoffeeProduct> onToggleFavorite;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.initialFavorite,
    required this.onToggleFavorite,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  DrinkSize _selectedSize = DrinkSize.small;
  bool _extraShot = false;
  bool _oatMilkUpgrade = false;
  bool _icedPreparation = false;
  int _quantity = 1;
  late bool _isFavorite;
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.initialFavorite;
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  double get _computedTotal {
    double unit = widget.product.priceTnd + _selectedSize.extraTnd;
    if (_extraShot) unit += 1.5;
    if (_oatMilkUpgrade) unit += 2.0;
    return unit * _quantity;
  }

  void _confirmAndPop() {
    final CartItem result = CartItem(
      product: widget.product,
      size: _selectedSize,
      extraShot: _extraShot,
      oatMilkUpgrade: _oatMilkUpgrade,
      icedPreparation: _icedPreparation,
      notes: _notesController.text.trim(),
      quantity: _quantity,
    );
    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.name),
        actions: [
          IconButton(
            tooltip: 'Toggle favorite',
            onPressed: () {
              setState(() => _isFavorite = !_isFavorite);
              widget.onToggleFavorite(widget.product);
            },
            icon: Icon(
              _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: _isFavorite ? Colors.redAccent : Colors.white,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  SantoriniAssetImage(
                    assetPath: widget.product.imageAsset,
                    width: 78,
                    height: 78,
                    borderRadius: BorderRadius.circular(39),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.product.category,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: SantoriniTheme.warmGold,
                            letterSpacing: 0.6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.product.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: SantoriniTheme.primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.product.description,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: SantoriniTheme.textMuted,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Base price: ${widget.product.formattedPrice}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: SantoriniTheme.primaryBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Cup Size',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: SantoriniTheme.primaryBlue,
                    ),
                  ),
                  RadioGroup<DrinkSize>(
                    groupValue: _selectedSize,
                    onChanged: (DrinkSize? value) {
                      if (value != null) {
                        setState(() => _selectedSize = value);
                      }
                    },
                    child: Column(
                      children: DrinkSize.values
                          .map(
                            (size) => RadioListTile<DrinkSize>(
                              contentPadding: EdgeInsets.zero,
                              value: size,
                              activeColor: SantoriniTheme.primaryBlue,
                              title: Text(size.label),
                              subtitle: Text(
                                size.extraTnd == 0
                                    ? 'Standard size'
                                    : '+${CartItem.formatTnd(size.extraTnd)}',
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Customize Add-Ons',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: SantoriniTheme.primaryBlue,
                    ),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    activeColor: SantoriniTheme.primaryBlue,
                    value: _extraShot,
                    title: const Text('Extra Espresso Shot'),
                    subtitle: const Text('+1.5 TND'),
                    onChanged: (bool? val) =>
                        setState(() => _extraShot = val ?? false),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    activeColor: SantoriniTheme.primaryBlue,
                    value: _oatMilkUpgrade,
                    title: const Text('Oat Milk Upgrade'),
                    subtitle: const Text('+2 TND'),
                    onChanged: (bool? val) =>
                        setState(() => _oatMilkUpgrade = val ?? false),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    activeColor: SantoriniTheme.primaryBlue,
                    value: _icedPreparation,
                    title: const Text('Serve Over Ice'),
                    subtitle: const Text('Complimentary'),
                    onChanged: (bool? val) =>
                        setState(() => _icedPreparation = val ?? false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _notesController,
            decoration: const InputDecoration(
              labelText: 'Barista Notes (optional)',
              hintText: 'e.g. Less sugar, extra hot...',
              prefixIcon: Icon(Icons.edit_note_rounded),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: SantoriniTheme.primaryBlue.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: _quantity > 1
                          ? () => setState(() => _quantity -= 1)
                          : null,
                      icon: const Icon(Icons.remove_rounded),
                    ),
                    Text(
                      '$_quantity',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: SantoriniTheme.primaryBlue,
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _quantity += 1),
                      icon: const Icon(Icons.add_rounded),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: _confirmAndPop,
                  child: Text(
                    'Add to Bag • ${CartItem.formatTnd(_computedTotal)}',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Menu'),
            ),
          ),
        ],
      ),
    );
  }
}
