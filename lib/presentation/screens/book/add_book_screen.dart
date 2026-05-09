import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/enums/app_enums.dart';
import '../../../core/utils/validators.dart';
import '../../providers/book_provider.dart';

class AddBookScreen extends ConsumerStatefulWidget {
  const AddBookScreen({super.key});

  @override
  ConsumerState<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends ConsumerState<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _isbnController = TextEditingController();
  final _languageController = TextEditingController(text: 'English');
  final _preferredSwapController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  final Set<String> _selectedGenres = {};
  final Set<ExchangeType> _selectedExchangeTypes = {ExchangeType.exchange};
  BookCondition _selectedCondition = BookCondition.good;

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _isbnController.dispose();
    _languageController.dispose();
    _preferredSwapController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AddBookState>(addBookControllerProvider, (previous, next) {
      if (previous?.error != next.error && next.error != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!)),
        );
      }
    });

    final addBookState = ref.watch(addBookControllerProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('List a Book')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Share a book with your community',
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Add the cover, describe the condition honestly, and choose how neighbors can request it.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 24),
                        Text('Cover image', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 12),
                        addBookState.coverImage == null
                            ? OutlinedButton.icon(
                                onPressed: addBookState.isSubmitting
                                    ? null
                                    : () {
                                        ref
                                            .read(
                                              addBookControllerProvider.notifier,
                                            )
                                            .pickCoverImage();
                                      },
                                icon: const Icon(Icons.photo_library_outlined),
                                label: const Text('Choose from gallery'),
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _PickedCoverPreview(
                                    file: addBookState.coverImage!,
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      OutlinedButton(
                                        onPressed: addBookState.isSubmitting
                                            ? null
                                            : () {
                                                ref
                                                    .read(
                                                      addBookControllerProvider
                                                          .notifier,
                                                    )
                                                    .pickCoverImage();
                                              },
                                        child: const Text('Replace'),
                                      ),
                                      const SizedBox(width: 10),
                                      TextButton(
                                        onPressed: addBookState.isSubmitting
                                            ? null
                                            : () {
                                                ref
                                                    .read(
                                                      addBookControllerProvider
                                                          .notifier,
                                                    )
                                                    .removeCoverImage();
                                              },
                                        child: const Text('Remove'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _titleController,
                          validator: Validators.validateBookTitle,
                          decoration: const InputDecoration(labelText: 'Title'),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _authorController,
                          validator: (value) =>
                              Validators.validateRequired(value, 'Author'),
                          decoration: const InputDecoration(labelText: 'Author'),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _isbnController,
                          decoration: const InputDecoration(
                            labelText: 'ISBN (optional)',
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _languageController,
                          validator: (value) =>
                              Validators.validateRequired(value, 'Language'),
                          decoration: const InputDecoration(
                            labelText: 'Language',
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text('Genres', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: GenreCategory.values.map((genre) {
                            final label = genre.displayName;
                            final isSelected = _selectedGenres.contains(label);
                            return FilterChip(
                              label: Text(label),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  if (selected) {
                                    _selectedGenres.add(label);
                                  } else {
                                    _selectedGenres.remove(label);
                                  }
                                });
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        Text('Condition', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: BookCondition.values.map((condition) {
                            return ChoiceChip(
                              label: Text(condition.displayName),
                              selected: _selectedCondition == condition,
                              onSelected: (_) {
                                setState(() {
                                  _selectedCondition = condition;
                                });
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Exchange type',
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
                        if (_selectedExchangeTypes.contains(ExchangeType.sell))
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: TextFormField(
                              controller: _priceController,
                              keyboardType:
                                  const TextInputType.numberWithOptions(decimal: true),
                              validator: (value) {
                                if (!_selectedExchangeTypes.contains(
                                  ExchangeType.sell,
                                )) {
                                  return null;
                                }
                                return Validators.validateNumber(
                                  value,
                                  'Price',
                                );
                              },
                              decoration: const InputDecoration(
                                labelText: 'Price',
                                prefixText: '\$ ',
                              ),
                            ),
                          ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _preferredSwapController,
                          decoration: const InputDecoration(
                            labelText: 'Preferred swap genres or titles',
                            hintText: 'Poetry, African fiction, philosophy...',
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _descriptionController,
                          maxLines: 5,
                          validator: (value) {
                            if (value != null && value.length > 1000) {
                              return 'Description must be at most 1000 characters';
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            labelText: 'Description',
                            hintText:
                                'Share condition details, annotations, or why someone might love this book.',
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: addBookState.isSubmitting
                                ? null
                                : () async {
                                    if (!_formKey.currentState!.validate()) {
                                      return;
                                    }

                                    if (_selectedGenres.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Choose at least one genre.',
                                          ),
                                        ),
                                      );
                                      return;
                                    }

                                    if (_selectedExchangeTypes.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Choose at least one exchange type.',
                                          ),
                                        ),
                                      );
                                      return;
                                    }

                                    final listingId = await ref
                                        .read(addBookControllerProvider.notifier)
                                        .submitListing(
                                          title: _titleController.text.trim(),
                                          author: _authorController.text.trim(),
                                          description:
                                              _descriptionController.text.trim(),
                                          isbn: _isbnController.text.trim(),
                                          genres: _selectedGenres.toList(),
                                          language:
                                              _languageController.text.trim(),
                                          condition: _selectedCondition,
                                          exchangeTypes:
                                              _selectedExchangeTypes.toList(),
                                          preferredSwap:
                                              _preferredSwapController.text.trim(),
                                          priceText: _priceController.text.trim(),
                                        );

                                    if (listingId != null && mounted) {
                                      context.go('/books/$listingId');
                                    }
                                  },
                            child: Text(
                              addBookState.isSubmitting
                                  ? 'Publishing listing...'
                                  : 'Publish listing',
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

class _PickedCoverPreview extends StatelessWidget {
  final XFile file;

  const _PickedCoverPreview({required this.file});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List>(
      future: file.readAsBytes(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Container(
            height: 220,
            decoration: BoxDecoration(
              color: const Color(0xFFF1E8DF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }

        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.memory(
            snapshot.data!,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}
