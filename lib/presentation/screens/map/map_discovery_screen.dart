import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/book_provider.dart';
import '../../widgets/book/book_listing_card.dart';
import '../../widgets/common/empty_state_panel.dart';
import '../../widgets/common/section_header.dart';

class MapDiscoveryScreen extends ConsumerWidget {
  const MapDiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listingsAsync = ref.watch(discoverableListingsProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
      children: [
        const SectionHeader(
          title: 'Map Discovery',
          subtitle: 'Your geospatial browsing shell is ready for live map wiring',
        ),
        const SizedBox(height: 14),
        Container(
          height: 240,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFEEE3D7), Color(0xFFF7F2EC)],
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Stack(
            children: const [
              Positioned(
                top: 36,
                left: 42,
                child: _MapPin(label: 'Borrow'),
              ),
              Positioned(
                top: 96,
                right: 58,
                child: _MapPin(label: 'Swap'),
              ),
              Positioned(
                bottom: 34,
                left: 110,
                child: _MapPin(label: 'Gift'),
              ),
              Center(
                child: Icon(
                  Icons.map_rounded,
                  size: 84,
                  color: Color(0x665C3D2E),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const EmptyStatePanel(
          icon: Icons.my_location_rounded,
          title: 'Google Maps can plug in here next',
          message:
              'The screen is already routed inside the shell. Next step is wiring clustered map markers and radius filters to this discoverable listing stream.',
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          title: 'Nearby Previews',
          subtitle: 'The same live Firestore data the map will visualize',
        ),
        const SizedBox(height: 14),
        listingsAsync.when(
          loading: () => const _MapLoadingState(),
          error: (error, _) => EmptyStatePanel(
            icon: Icons.error_outline_rounded,
            title: 'Could not load nearby books',
            message: error.toString(),
          ),
          data: (listings) {
            if (listings.isEmpty) {
              return const EmptyStatePanel(
                icon: Icons.menu_book_outlined,
                title: 'No nearby pins yet',
                message:
                    'Once local readers begin listing books, they’ll appear here and on the map layer.',
              );
            }

            return SizedBox(
              height: 326,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: listings.take(8).length,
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

class _MapPin extends StatelessWidget {
  final String label;

  const _MapPin({required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(label),
        ),
        const Icon(Icons.location_on_rounded, color: Color(0xFF5C3D2E)),
      ],
    );
  }
}

class _MapLoadingState extends StatelessWidget {
  const _MapLoadingState();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: const Color(0xFFF1E8DF),
        borderRadius: BorderRadius.circular(24),
      ),
    );
  }
}
