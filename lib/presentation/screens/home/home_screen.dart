import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/models/book/book_listing_model.dart';
import '../../providers/book_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/book/book_listing_card.dart';
import '../../widgets/common/empty_state_panel.dart';
import '../../widgets/common/section_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedAsync = ref.watch(discoveryFeedProvider);
    final appUser = ref.watch(currentAppUserProvider).asData?.value;
    final city = appUser?.location['city']?.toString();

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(discoveryFeedProvider);
        await Future<void>.delayed(const Duration(milliseconds: 350));
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
        children: [
          _HomeHero(
            displayName: appUser?.displayName ?? 'Reader',
            city: city,
          ),
          const SizedBox(height: 24),
          feedAsync.when(
            loading: () => const _FeedSkeleton(),
            error: (error, _) => EmptyStatePanel(
              icon: Icons.wifi_tethering_error_rounded,
              title: 'We hit a snag loading the feed',
              message: error.toString(),
            ),
            data: (feed) {
              if (feed.nearby.isEmpty &&
                  feed.trending.isEmpty &&
                  feed.recommended.isEmpty &&
                  feed.fresh.isEmpty) {
                return const EmptyStatePanel(
                  icon: Icons.menu_book_rounded,
                  title: 'Your neighborhood shelf is still quiet',
                  message:
                      'List the first book or invite a friend to kick off the exchange circle nearby.',
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(
                    title: 'Nearby Books',
                    subtitle: city == null || city.isEmpty
                        ? 'Fresh finds around your area'
                        : 'Fresh finds around $city',
                  ),
                  const SizedBox(height: 14),
                  _HorizontalShelf(listings: feed.nearby),
                  const SizedBox(height: 28),
                  const SectionHeader(
                    title: 'Trending Now',
                    subtitle: 'The books getting the warmest local attention',
                  ),
                  const SizedBox(height: 14),
                  _HorizontalShelf(listings: feed.trending),
                  const SizedBox(height: 28),
                  const SectionHeader(
                    title: 'For Your Shelf',
                    subtitle: 'Ranked around the genres you said you love',
                  ),
                  const SizedBox(height: 14),
                  _HorizontalShelf(listings: feed.recommended),
                  const SizedBox(height: 28),
                  const SectionHeader(
                    title: 'Fresh from the Community',
                    subtitle: 'Newly listed books that just landed nearby',
                  ),
                  const SizedBox(height: 14),
                  _HorizontalShelf(listings: feed.fresh),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _HomeHero extends StatelessWidget {
  final String displayName;
  final String? city;

  const _HomeHero({required this.displayName, this.city});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF7EDE1),
            Color(0xFFEFD6C1),
            Color(0xFFD8B39B),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.white.withOpacity(0.75),
            child: Text(
              displayName.isEmpty ? 'B' : displayName[0].toUpperCase(),
              style: theme.textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Good to see you, $displayName',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            city == null || city!.isEmpty
                ? 'Your next thoughtful exchange might already be a few streets away.'
                : 'Your BOOXG feed is tuned for $city and the readers around you.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _HeroBadge(label: 'Warm recommendations'),
              _HeroBadge(label: 'Nearby swaps'),
              _HeroBadge(label: 'Club-ready reads'),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroBadge extends StatelessWidget {
  final String label;

  const _HeroBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.82),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label),
    );
  }
}

class _HorizontalShelf extends StatelessWidget {
  final List<BookListingModel> listings;

  const _HorizontalShelf({required this.listings});

  @override
  Widget build(BuildContext context) {
    if (listings.isEmpty) {
      return const EmptyStatePanel(
        icon: Icons.menu_book_outlined,
        title: 'Nothing here yet',
        message:
            'As more readers list books nearby, this shelf will start to fill in.',
      );
    }

    return SizedBox(
      height: 326,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: listings.length,
        separatorBuilder: (context, index) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final listing = listings[index];
          return BookListingCard(
            listing: listing,
            onTap: () => context.push('/books/${listing.id}'),
          );
        },
      ),
    );
  }
}

class _FeedSkeleton extends StatelessWidget {
  const _FeedSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        3,
        (index) => Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Container(
            height: 220,
            decoration: BoxDecoration(
              color: const Color(0xFFF1E8DF),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
      ),
    );
  }
}
