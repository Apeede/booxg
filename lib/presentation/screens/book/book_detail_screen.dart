import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/theme/app_colors.dart';
import '../../../data/models/book/book_listing_model.dart';
import '../../providers/book_provider.dart';
import '../../widgets/common/empty_state_panel.dart';

class BookDetailScreen extends ConsumerWidget {
  final String listingId;

  const BookDetailScreen({super.key, required this.listingId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listingAsync = ref.watch(listingDetailsProvider(listingId));

    return Scaffold(
      appBar: AppBar(title: const Text('Book Details')),
      body: listingAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(error.toString(), textAlign: TextAlign.center),
          ),
        ),
        data: (listing) {
          if (listing == null) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: EmptyStatePanel(
                  icon: Icons.menu_book_outlined,
                  title: 'This listing is no longer available',
                  message:
                      'It may have been removed, completed, or is still syncing from Firestore.',
                ),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 920),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth > 720;

                        if (isWide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 280,
                                child: _DetailCover(listing: listing),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: _DetailContent(listing: listing),
                              ),
                            ],
                          );
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _DetailCover(listing: listing),
                            const SizedBox(height: 24),
                            _DetailContent(listing: listing),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DetailCover extends StatelessWidget {
  final BookListingModel listing;

  const _DetailCover({required this.listing});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.headlineSmall?.copyWith(
      color: Colors.white,
    );

    return Hero(
      tag: 'listing-cover-${listing.id}',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: AspectRatio(
          aspectRatio: 0.74,
          child: listing.coverImage.isNotEmpty
              ? Image.network(
                  listing.coverImage,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return _FallbackDetailCover(
                      title: listing.title,
                      author: listing.author,
                      titleStyle: titleStyle,
                    );
                  },
                )
              : _FallbackDetailCover(
                  title: listing.title,
                  author: listing.author,
                  titleStyle: titleStyle,
                ),
        ),
      ),
    );
  }
}

class _FallbackDetailCover extends StatelessWidget {
  final String title;
  final String author;
  final TextStyle? titleStyle;

  const _FallbackDetailCover({
    required this.title,
    required this.author,
    required this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5C3D2E), Color(0xFFC97B63)],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              title,
              style: titleStyle,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Text(
              author,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailContent extends StatelessWidget {
  final BookListingModel listing;

  const _DetailContent({required this.listing});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(listing.title, style: theme.textTheme.displayMedium),
        const SizedBox(height: 8),
        Text(listing.author, style: theme.textTheme.titleLarge),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final genre in listing.genres)
              _InfoPill(label: genre),
            _InfoPill(label: listing.condition.displayName),
            if (listing.language != null) _InfoPill(label: listing.language!),
          ],
        ),
        const SizedBox(height: 20),
        _InfoCard(
          title: 'About this copy',
          child: Text(
            listing.description?.isNotEmpty == true
                ? listing.description!
                : 'The owner has not added a full description yet, but the listing is live and ready for requests.',
            style: theme.textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 16),
        _InfoCard(
          title: 'Exchange options',
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: listing.exchangeTypes
                .map((type) => _InfoPill(label: type.displayName))
                .toList(),
          ),
        ),
        const SizedBox(height: 16),
        _InfoCard(
          title: 'Owner',
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage:
                    listing.ownerPhoto != null ? NetworkImage(listing.ownerPhoto!) : null,
                child: listing.ownerPhoto == null
                    ? Text(listing.ownerName.isEmpty
                        ? 'B'
                        : listing.ownerName[0].toUpperCase())
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(listing.ownerName, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      '${listing.ownerRating.toStringAsFixed(1)} community rating',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _InfoCard(
          title: 'Discussion starters',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PromptRow(
                text:
                    'What emotional tone do you expect from "${listing.title}" before you even open it?',
              ),
              _PromptRow(
                text:
                    'Would this make a better solo read, book-club pick, or thoughtful swap recommendation?',
              ),
              _PromptRow(
                text:
                    'What kind of reader in your community would love this most?',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.swap_horiz_rounded),
                label: const Text('Request Exchange'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.chat_bubble_outline_rounded),
                label: const Text('Chat Owner'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'AI summaries and smart matching can plug into this detail layout next without changing the screen structure.',
          style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _InfoCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final String label;

  const _InfoPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF6EFE8),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label),
    );
  }
}

class _PromptRow extends StatelessWidget {
  final String text;

  const _PromptRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 7),
            child: Icon(Icons.circle, size: 7, color: AppColors.accent),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
