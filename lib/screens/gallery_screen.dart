import 'package:flutter/material.dart';
import '../models/coffee_product.dart';
import '../theme/santorini_theme.dart';
import '../widgets/santorini_asset_image.dart';
import '../widgets/section_header.dart';
import '../widgets/testimonial_card.dart';

/// Gallery GridView and customer testimonials screen with tap, double-tap,
/// long-press, and horizontal swipe gesture recognition.
class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final Set<int> _likedPhotoIndices = <int>{};

  void _toggleLike(int index) {
    final GalleryPhoto photo = SantoriniCatalog.galleryPhotos[index];
    setState(() {
      if (_likedPhotoIndices.contains(index)) {
        _likedPhotoIndices.remove(index);
      } else {
        _likedPhotoIndices.add(index);
      }
    });
    final bool liked = _likedPhotoIndices.contains(index);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            liked ? 'Liked "${photo.title}"' : 'Removed like from "${photo.title}"',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _openLightbox(int initialIndex) {
    int currentIndex = initialIndex;
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final GalleryPhoto photo = SantoriniCatalog.galleryPhotos[currentIndex];
            return Dialog(
              backgroundColor: SantoriniTheme.primaryDark,
              insetPadding: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: GestureDetector(
                onHorizontalDragEnd: (details) {
                  final double velocity = details.primaryVelocity ?? 0;
                  if (velocity < -150) {
                    setDialogState(() {
                      currentIndex = (currentIndex + 1) %
                          SantoriniCatalog.galleryPhotos.length;
                    });
                  } else if (velocity > 150) {
                    setDialogState(() {
                      currentIndex = (currentIndex -
                              1 +
                              SantoriniCatalog.galleryPhotos.length) %
                          SantoriniCatalog.galleryPhotos.length;
                    });
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            photo.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            icon: const Icon(Icons.close_rounded, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SantoriniAssetImage(
                        assetPath: photo.imageAsset,
                        height: 260,
                        width: double.infinity,
                        borderRadius: BorderRadius.circular(16),
                        fallbackIcon: Icons.photo_camera_rounded,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        photo.subtitle,
                        style: const TextStyle(color: Colors.white70, fontSize: 13.5),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Swipe left or right to browse photos',
                        style: TextStyle(color: Colors.white54, fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        const Text(
          'Our Coffee Gallery',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: SantoriniTheme.primaryBlue,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Tap to preview • Double-tap to like • Long-press for details',
          style: TextStyle(
            fontSize: 12.5,
            color: SantoriniTheme.textMuted,
          ),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: SantoriniCatalog.galleryPhotos.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.0,
          ),
          itemBuilder: (context, index) {
            final GalleryPhoto photo = SantoriniCatalog.galleryPhotos[index];
            final bool isLiked = _likedPhotoIndices.contains(index);
            return GestureDetector(
              onTap: () => _openLightbox(index),
              onDoubleTap: () => _toggleLike(index),
              onLongPress: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text('${photo.title}: ${photo.subtitle}'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
              },
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    SantoriniAssetImage(
                      assetPath: photo.imageAsset,
                      fit: BoxFit.cover,
                      fallbackIcon: Icons.photo_camera_rounded,
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              SantoriniTheme.primaryDark.withValues(alpha: 0.88),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: Text(
                          photo.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: InkWell(
                        onTap: () => _toggleLike(index),
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.black.withValues(alpha: 0.45),
                          child: Icon(
                            isLiked
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 16,
                            color: isLiked ? Colors.redAccent : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SectionHeader(title: 'What Our Customers Say'),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: SantoriniCatalog.testimonials.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) => TestimonialCard(
            testimonial: SantoriniCatalog.testimonials[index],
          ),
        ),
      ],
    );
  }
}
