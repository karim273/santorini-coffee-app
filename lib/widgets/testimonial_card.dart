import 'package:flutter/material.dart';
import '../models/coffee_product.dart';
import '../theme/santorini_theme.dart';

/// Displays a customer review quote on the Gallery screen.
class TestimonialCard extends StatelessWidget {
  final Testimonial testimonial;

  const TestimonialCard({
    super.key,
    required this.testimonial,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.format_quote_rounded,
              color: SantoriniTheme.warmGold,
              size: 26,
            ),
            const SizedBox(height: 6),
            Text(
              '"${testimonial.quote}"',
              style: const TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: 14,
                height: 1.5,
                color: SantoriniTheme.textDark,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              testimonial.author,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: SantoriniTheme.primaryBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
