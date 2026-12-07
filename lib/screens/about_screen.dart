import 'package:flutter/material.dart';
import '../models/coffee_product.dart';
import '../theme/santorini_theme.dart';
import '../widgets/santorini_asset_image.dart';

/// Stateless screen showcasing Santorini Coffee's story, atmosphere, and mission.
class AboutScreen extends StatelessWidget {
  final VoidCallback onExploreMenu;

  const AboutScreen({
    super.key,
    required this.onExploreMenu,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: SantoriniTheme.primaryBlue,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: SantoriniAssetImage(
                  assetPath: 'assets/images/logo.png',
                  width: 86,
                  height: 86,
                  borderRadius: BorderRadius.circular(43),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'About Santorini Coffee',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Inspired by the breathtaking beauty of the Greek islands',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 13.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...SantoriniCatalog.aboutSections.map(
          (section) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      section.title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: SantoriniTheme.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      section.body,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.55,
                        color: SantoriniTheme.textDark,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        ElevatedButton.icon(
          onPressed: onExploreMenu,
          icon: const Icon(Icons.coffee_rounded),
          label: const Text('Explore Our Menu'),
        ),
        const SizedBox(height: 18),
        const Center(
          child: Text(
            '© 2025 Santorini Coffee. All rights reserved.',
            style: TextStyle(
              fontSize: 12,
              color: SantoriniTheme.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}
