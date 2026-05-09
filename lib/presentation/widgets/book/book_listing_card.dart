import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../config/theme/app_colors.dart';
import '../../../data/models/book/book_listing_model.dart';

class BookListingCard extends StatelessWidget {
  final BookListingModel listing;
  final VoidCallback? onTap;
  final double width;

  const BookListingCard({
    super.key,
    required this.listing,
    this.onTap,
    this.width = 224,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: width,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Hero(
                    tag: 'listing-cover-${listing.id}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: _BookCover(listing: listing),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        listing.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _Pill(
                      label: listing.exchangeTypes.isEmpty
                          ? 'Share'
                          : listing.exchangeTypes.first.displayName,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  listing.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (listing.genres.isNotEmpty)
                      _MetaChip(label: listing.genres.first),
                    _MetaChip(label: _distanceLabel()),
                    if (listing.price != null)
                      _MetaChip(label: '\$${listing.price!.toStringAsFixed(0)}'),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: const Color(0xFFF0E4D8),
                      backgroundImage: listing.ownerPhoto != null
                          ? NetworkImage(listing.ownerPhoto!)
                          : null,
                      child: listing.ownerPhoto == null
                          ? Text(
                              listing.ownerName.isEmpty
                                  ? 'B'
                                  : listing.ownerName[0].toUpperCase(),
                              style: theme.textTheme.labelMedium,
                            )
                          : null,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        listing.ownerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                    const Icon(
                      Icons.star_rounded,
                      color: AppColors.accent,
                      size: 16,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      listing.ownerRating.toStringAsFixed(1),
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _distanceLabel() {
    if (listing.distance <= 0) {
      return 'Local pick';
    }
    return '${listing.distance.toStringAsFixed(1)} km';
  }
}

class _BookCover extends StatelessWidget {
  final BookListingModel listing;

  const _BookCover({required this.listing});

  @override
  Widget build(BuildContext context) {
    if (listing.coverImage.isEmpty) {
      return _FallbackCover(listing: listing);
    }

    return CachedNetworkImage(
      imageUrl: listing.coverImage,
      fit: BoxFit.cover,
      width: double.infinity,
      errorWidget: (context, _, __) => _FallbackCover(listing: listing),
      placeholder: (context, _) => const DecoratedBox(
        decoration: BoxDecoration(color: Color(0xFFF1E7DE)),
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
    );
  }
}

class _FallbackCover extends StatelessWidget {
  final BookListingModel listing;

  const _FallbackCover({required this.listing});

  @override
  Widget build(BuildContext context) {
    final colors = _paletteFor(listing.title);

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              listing.title,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              listing.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Color> _paletteFor(String seed) {
    final palettes = [
      [const Color(0xFF5C3D2E), const Color(0xFFC97B63)],
      [const Color(0xFF7E5A3C), const Color(0xFFD4A373)],
      [const Color(0xFF345B63), const Color(0xFF7E9F8A)],
      [const Color(0xFF784F41), const Color(0xFFCF9D7A)],
    ];
    return palettes[seed.length % palettes.length];
  }
}

class _Pill extends StatelessWidget {
  final String label;

  const _Pill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF4E8DD),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final String label;

  const _MetaChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE6D7CA)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall,
      ),
    );
  }
}
