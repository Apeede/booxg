import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/models/user/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/book_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/book/book_listing_card.dart';
import '../../widgets/common/empty_state_panel.dart';
import '../../widgets/common/section_header.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appUserAsync = ref.watch(currentAppUserProvider);
    final userListingsAsync = ref.watch(userListingsProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
      children: [
        appUserAsync.when(
          loading: () => const _ProfileSkeleton(),
          error: (error, _) => EmptyStatePanel(
            icon: Icons.error_outline_rounded,
            title: 'We could not load your profile',
            message: error.toString(),
          ),
          data: (user) {
            if (user == null) {
              return const EmptyStatePanel(
                icon: Icons.person_outline_rounded,
                title: 'Profile not available',
                message:
                    'Complete onboarding to unlock your reading identity and exchange history.',
              );
            }

            return _ProfileHeader(
              user: user,
              onSignOut: () =>
                  ref.read(authStateNotifierProvider.notifier).signOut(),
            );
          },
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          title: 'Your Active Listings',
          subtitle: 'Everything currently visible to the community',
        ),
        const SizedBox(height: 14),
        userListingsAsync.when(
          loading: () => const _ProfileSkeleton(),
          error: (error, _) => EmptyStatePanel(
            icon: Icons.error_outline_rounded,
            title: 'Could not load your books',
            message: error.toString(),
          ),
          data: (listings) {
            if (listings.isEmpty) {
              return const EmptyStatePanel(
                icon: Icons.menu_book_rounded,
                title: 'You haven’t listed any books yet',
                message:
                    'Use the “List a Book” button to add your first exchange-ready title.',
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
          },
        ),
      ],
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final UserModel user;
  final VoidCallback onSignOut;

  const _ProfileHeader({
    required this.user,
    required this.onSignOut,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stats = user.stats;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage:
                    user.profilePhoto != null ? NetworkImage(user.profilePhoto!) : null,
                child: user.profilePhoto == null
                    ? Text(
                        user.displayName.isEmpty
                            ? 'B'
                            : user.displayName[0].toUpperCase(),
                        style: theme.textTheme.titleLarge,
                      )
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.displayName, style: theme.textTheme.headlineSmall),
                    const SizedBox(height: 4),
                    Text(
                      user.readerLevel.displayName,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              OutlinedButton(
                onPressed: onSignOut,
                child: const Text('Sign Out'),
              ),
            ],
          ),
          if (user.bio != null && user.bio!.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(user.bio!, style: theme.textTheme.bodyMedium),
          ],
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _StatChip(
                label: 'Books shared',
                value: '${stats['booksShared'] ?? 0}',
              ),
              _StatChip(
                label: 'Exchanges',
                value: '${stats['exchangesCompleted'] ?? 0}',
              ),
              _StatChip(
                label: 'Streak',
                value: '${user.readingStreak} days',
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text('Favorite genres', style: theme.textTheme.titleMedium),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: user.favoriteGenres
                .map((genre) => _GenrePill(label: genre))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;

  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF6EFE8),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 2),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _GenrePill extends StatelessWidget {
  final String label;

  const _GenrePill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE3D8CD)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label),
    );
  }
}

class _ProfileSkeleton extends StatelessWidget {
  const _ProfileSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: const Color(0xFFF1E8DF),
        borderRadius: BorderRadius.circular(24),
      ),
    );
  }
}
