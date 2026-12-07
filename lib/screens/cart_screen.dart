import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../theme/santorini_theme.dart';

/// Order Bag screen pushed onto the navigation stack, featuring Dismissible
/// swipe-to-remove gestures, pickup/dine-in Radio controls, and checkout.
class CartScreen extends StatefulWidget {
  final List<CartItem> items;
  final VoidCallback onCartUpdated;

  const CartScreen({
    super.key,
    required this.items,
    required this.onCartUpdated,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String _orderMode = 'Counter Pickup';

  double get _totalAmount => widget.items.fold<double>(
        0,
        (sum, item) => sum + item.totalPrice,
      );

  void _confirmOrder() {
    final String orderMode = _orderMode;
    setState(() => widget.items.clear());
    widget.onCartUpdated();
    Navigator.pop(context, 'Order confirmed for $orderMode!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Order Bag'),
      ),
      body: widget.items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.shopping_bag_outlined,
                      size: 64,
                      color: SantoriniTheme.textMuted,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Your order bag is empty',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: SantoriniTheme.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Browse our coffee & tea menu to add your favorite drinks.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: SantoriniTheme.textMuted),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Browse Menu'),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Card(
                    child: RadioGroup<String>(
                      groupValue: _orderMode,
                      onChanged: (val) => setState(
                        () => _orderMode = val ?? 'Counter Pickup',
                      ),
                      child: const Column(
                        children: [
                          RadioListTile<String>(
                            value: 'Counter Pickup',
                            activeColor: SantoriniTheme.primaryBlue,
                            title: Text('Counter Pickup'),
                          ),
                          RadioListTile<String>(
                            value: 'Dine-In Table',
                            activeColor: SantoriniTheme.primaryBlue,
                            title: Text('Dine-In Table'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: widget.items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final CartItem item = widget.items[index];
                      return Dismissible(
                        key: ObjectKey(item),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: Colors.redAccent,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.delete_rounded,
                            color: Colors.white,
                          ),
                        ),
                        onDismissed: (_) {
                          setState(() => widget.items.removeAt(index));
                          widget.onCartUpdated();
                        },
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.product.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15,
                                          color: SantoriniTheme.primaryBlue,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        item.summaryLine,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: SantoriniTheme.textMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        CartItem.formatTnd(item.totalPrice),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          color: SantoriniTheme.primaryBlue,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          if (item.quantity > 1) {
                                            item.quantity -= 1;
                                          } else {
                                            widget.items.removeAt(index);
                                          }
                                        });
                                        widget.onCartUpdated();
                                      },
                                      icon: const Icon(
                                        Icons.remove_circle_outline_rounded,
                                      ),
                                    ),
                                    Text(
                                      '${item.quantity}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        setState(() => item.quantity += 1);
                                        widget.onCartUpdated();
                                      },
                                      icon: const Icon(
                                        Icons.add_circle_outline_rounded,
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
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide(color: Color(0x1F192D48)),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              CartItem.formatTnd(_totalAmount),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: SantoriniTheme.primaryBlue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _confirmOrder,
                            child: const Text('Confirm Order'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
