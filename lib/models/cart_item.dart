import 'coffee_product.dart';

/// Represents a customized order line item inside the user's cart.
class CartItem {
  final CoffeeProduct product;
  final DrinkSize size;
  final bool extraShot;
  final bool oatMilkUpgrade;
  final bool icedPreparation;
  final String notes;
  int quantity;

  CartItem({
    required this.product,
    required this.size,
    this.extraShot = false,
    this.oatMilkUpgrade = false,
    this.icedPreparation = false,
    this.notes = '',
    this.quantity = 1,
  });

  double get unitPrice {
    double total = product.priceTnd + size.extraTnd;
    if (extraShot) total += 1.5;
    if (oatMilkUpgrade) total += 2.0;
    return total;
  }

  double get totalPrice => unitPrice * quantity;

  String get summaryLine {
    final List<String> parts = [size.label];
    if (extraShot) parts.add('Extra Shot');
    if (oatMilkUpgrade) parts.add('Oat Milk');
    if (icedPreparation) parts.add('Iced');
    if (notes.trim().isNotEmpty) parts.add('Note: ${notes.trim()}');
    return parts.join(' • ');
  }

  static String formatTnd(double value) {
    final bool isWhole = value == value.roundToDouble();
    return '${isWhole ? value.toInt() : value.toStringAsFixed(1)} TND';
  }
}
