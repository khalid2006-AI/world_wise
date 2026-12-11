import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/country_provider.dart';
import '../providers/favorites_provider.dart';
import '../shared/country_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countriesAsync = ref.watch(countriesProvider);
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
      ),
      body: countriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (countries) {

          final favoriteCountries = countries
              .where((country) => favorites.contains(country.code))
              .toList();

          if (favoriteCountries.isEmpty) {
            return const Center(
              child: Text('No favorite countries yet!'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favoriteCountries.length,
            itemBuilder: (context, index) {
              final country = favoriteCountries[index];

              return CountryCard(
                country: country,
                isFavorite: true,
                onTap: () {
                  context.push('/country/${country.code}');
                },
                onFavoriteTap: () {

                  ref
                      .read(favoritesProvider.notifier)
                      .toggleFavorite(country.code);
                },
              );
            },
          );
        },
      ),
    );
  }
}