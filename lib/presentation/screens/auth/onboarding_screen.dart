import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/enums/app_enums.dart';
import '../../../core/utils/validators.dart';
import '../../../data/models/common/location_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _displayNameController = TextEditingController();
  final _bioController = TextEditingController();
  final _cityController = TextEditingController();

  final Set<String> _selectedGenres = {};
  final Set<ExchangeType> _selectedExchangeTypes = {ExchangeType.exchange};

  double _readingHours = 4;
  bool _isCapturingLocation = false;
  LocationModel? _capturedLocation;
  bool _didSeedDefaults = false;

  @override
  void dispose() {
    _displayNameController.dispose();
    _bioController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authUser = ref.watch(currentUserProvider).asData?.value;
    final appUser = ref.watch(currentAppUserProvider).asData?.value;

    if (!_didSeedDefaults) {
      _displayNameController.text = (appUser?.displayName.isNotEmpty ?? false)
          ? appUser!.displayName
          : (authUser?.displayName ?? '');
      _cityController.text = appUser?.location['city']?.toString() ?? '';
      _bioController.text = appUser?.bio ?? '';
      _selectedGenres.addAll(appUser?.favoriteGenres ?? const []);
      final existingExchangeTypes =
          (appUser?.exchangePreferences['types'] as List?)
              ?.map((type) => ExchangeType.values.byName(type.toString()))
              .toSet() ??
          <ExchangeType>{};
      if (existingExchangeTypes.isNotEmpty) {
        _selectedExchangeTypes
          ..clear()
          ..addAll(existingExchangeTypes);
      }
      _didSeedDefaults = true;
    }

    ref.listen<UserProfileState>(userProfileControllerProvider, (previous, next) {
      if (previous?.error != next.error && next.error != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!)),
        );
      }

      if (previous?.isSaving == true && !next.isSaving && next.error == null) {
        if (mounted) {
          context.go('/home');
        }
      }
    });

    final profileState = ref.watch(userProfileControllerProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Set Up Your Reading Profile')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Make BOOXG feel local from day one',
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tell us what you read, how often you exchange, and where we should start looking for your next shelf match.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _displayNameController,
                          validator: Validators.validateFullName,
                          decoration: const InputDecoration(
                            labelText: 'Display name',
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _bioController,
                          maxLines: 3,
                          validator: Validators.validateBio,
                          decoration: const InputDecoration(
                            labelText: 'Short bio',
                            hintText:
                                'What do you love reading, swapping, or discussing?',
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Favorite genres',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: GenreCategory.values.map((genre) {
                            final isSelected = _selectedGenres.contains(
                              genre.displayName,
                            );
                            return FilterChip(
                              label: Text(genre.displayName),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  if (selected) {
                                    _selectedGenres.add(genre.displayName);
                                  } else {
                                    _selectedGenres.remove(genre.displayName);
                                  }
                                });
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Reading hours per week',
                          style: theme.textTheme.titleLarge,
                        ),
                        Slider(
                          value: _readingHours,
                          min: 1,
                          max: 20,
                          divisions: 19,
                          label: '${_readingHours.round()} hrs',
                          onChanged: (value) {
                            setState(() {
                              _readingHours = value;
                            });
                          },
                        ),
                        Text(
                          '${_readingHours.round()} hours each week',
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Preferred exchange styles',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: ExchangeType.values.map((type) {
                            final isSelected = _selectedExchangeTypes.contains(
                              type,
                            );
                            return FilterChip(
                              label: Text(type.displayName),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  if (selected) {
                                    _selectedExchangeTypes.add(type);
                                  } else {
                                    _selectedExchangeTypes.remove(type);
                                  }
                                });
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _cityController,
                          validator: (value) =>
                              Validators.validateRequired(value, 'City'),
                          decoration: const InputDecoration(
                            labelText: 'City or neighborhood',
                            hintText: 'Kampala, Makerere, Nairobi CBD...',
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6EFE8),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Location permissions',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _capturedLocation == null
                                    ? 'Use your current location for better nearby discovery and safer meetup suggestions.'
                                    : 'Using ${_capturedLocation!.address}',
                                style: theme.textTheme.bodySmall,
                              ),
                              const SizedBox(height: 12),
                              OutlinedButton.icon(
                                onPressed: _isCapturingLocation
                                    ? null
                                    : () async {
                                        setState(() {
                                          _isCapturingLocation = true;
                                        });

                                        final location = await ref
                                            .read(
                                              userProfileControllerProvider
                                                  .notifier,
                                            )
                                            .captureCurrentLocation();

                                        if (mounted) {
                                          setState(() {
                                            _capturedLocation = location;
                                            _isCapturingLocation = false;
                                          });
                                        }

                                        if (location == null && mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Location permission was not granted. You can still continue with a city name.',
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                icon: const Icon(Icons.my_location_rounded),
                                label: Text(
                                  _isCapturingLocation
                                      ? 'Checking location...'
                                      : 'Use current location',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: profileState.isSaving
                                ? null
                                : () async {
                                    if (!_formKey.currentState!.validate()) {
                                      return;
                                    }

                                    if (_selectedGenres.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Choose at least one favorite genre.',
                                          ),
                                        ),
                                      );
                                      return;
                                    }

                                    if (_selectedExchangeTypes.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Choose at least one exchange preference.',
                                          ),
                                        ),
                                      );
                                      return;
                                    }

                                    await ref
                                        .read(
                                          userProfileControllerProvider.notifier,
                                        )
                                        .completeOnboarding(
                                          displayName:
                                              _displayNameController.text.trim(),
                                          bio: _bioController.text.trim(),
                                          favoriteGenres:
                                              _selectedGenres.toList(),
                                          readingHoursPerWeek:
                                              _readingHours.round(),
                                          exchangeTypes:
                                              _selectedExchangeTypes.toList(),
                                          city: _cityController.text.trim(),
                                          currentLocation: _capturedLocation,
                                        );
                                  },
                            child: Text(
                              profileState.isSaving
                                  ? 'Saving profile...'
                                  : 'Complete setup',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
