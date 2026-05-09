import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/constants/app_constants.dart';
import 'config/theme/app_theme.dart';
import 'firebase_options.dart';
import 'presentation/navigation/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  String? firebaseInitializationError;

  if (_hasFirebasePlaceholderConfig()) {
    firebaseInitializationError =
        'Firebase is still using placeholder values in '
        '`lib/firebase_options.dart`. Replace them with your project config '
        'before running BOOXG.';
  } else {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (error) {
      firebaseInitializationError = error.toString();
    }
  }

  runApp(
    ProviderScope(
      child: BooXGApp(
        firebaseInitializationError: firebaseInitializationError,
      ),
    ),
  );
}

bool _hasFirebasePlaceholderConfig() {
  final options = DefaultFirebaseOptions.currentPlatform;
  return options.apiKey.contains('YOUR_') ||
      options.appId.contains('YOUR_') ||
      options.projectId.contains('YOUR_');
}

class BooXGApp extends ConsumerWidget {
  final String? firebaseInitializationError;

  const BooXGApp({super.key, this.firebaseInitializationError});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    if (firebaseInitializationError != null) {
      return MaterialApp(
        title: PlatformConstants.appName,
        theme: theme,
        debugShowCheckedModeBanner: false,
        home: FirebaseSetupRequiredScreen(
          message: firebaseInitializationError!,
        ),
      );
    }

    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: PlatformConstants.appName,
      theme: theme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

class FirebaseSetupRequiredScreen extends StatelessWidget {
  final String message;

  const FirebaseSetupRequiredScreen({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Finish Firebase Setup',
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      message,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Once your Firebase config is in place, the new auth, home feed, and listing flows will be ready to run.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
