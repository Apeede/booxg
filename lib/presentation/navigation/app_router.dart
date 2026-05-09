import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../providers/user_provider.dart';
import '../screens/auth/auth_screen.dart';
import '../screens/auth/onboarding_screen.dart';
import '../screens/auth/phone_auth_screen.dart';
import '../screens/book/add_book_screen.dart';
import '../screens/book/book_detail_screen.dart';
import '../screens/chat/chat_list_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/map/map_discovery_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../widgets/common/app_shell_scaffold.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authAsync = ref.watch(currentUserProvider);
  final appUserAsync = ref.watch(currentAppUserProvider);

  return GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const AuthScreen(),
        routes: [
          GoRoute(
            path: 'phone',
            name: 'phone-auth',
            builder: (context, state) => const PhoneAuthScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/map',
                name: 'map',
                builder: (context, state) => const MapDiscoveryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/chat',
                name: 'chat',
                builder: (context, state) => const ChatListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/add-book',
        name: 'add-book',
        builder: (context, state) => const AddBookScreen(),
      ),
      GoRoute(
        path: '/books/:id',
        name: 'book-detail',
        builder: (context, state) =>
            BookDetailScreen(listingId: state.pathParameters['id']!),
      ),
    ],
    redirect: (context, state) {
      final atAuth = state.matchedLocation == '/auth' ||
          state.matchedLocation == '/auth/phone';
      final atOnboarding = state.matchedLocation == '/onboarding';
      final authUser = authAsync.asData?.value;

      if (authAsync.isLoading) {
        return null;
      }

      if (authUser == null) {
        return atAuth ? null : '/auth';
      }

      if (appUserAsync.isLoading) {
        return null;
      }

      final appUser = appUserAsync.asData?.value;
      final hasCompletedOnboarding =
          appUser?.hasCompletedOnboarding ?? false;

      if (!hasCompletedOnboarding) {
        return atOnboarding ? null : '/onboarding';
      }

      if (atAuth || atOnboarding) {
        return '/home';
      }

      return null;
    },
    errorBuilder: (context, state) {
      return Scaffold(
        appBar: AppBar(title: const Text('Not Found')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'This page does not exist yet.\n${state.error ?? ''}',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    },
  );
});
