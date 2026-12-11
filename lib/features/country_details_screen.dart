import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/country_provider.dart';
import '../providers/favorites_provider.dart';

class CountryDetailsScreen extends ConsumerWidget {
  final String code;
  const CountryDetailsScreen({super.key, required this.code});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countriesAsync = ref.watch(countriesProvider);
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Country Details'),
        actions: [
          countriesAsync.maybeWhen(
            data: (countries) {
              final country = countries.where((c) => c.code == code).firstOrNull;
              if (country == null) return const SizedBox();
              final isFav = favorites.contains(country.code);
              return IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.redAccent : null,
                ),
                onPressed: () {
                  ref.read(favoritesProvider.notifier).toggleFavorite(country.code);
                },
              );
            },
            orElse: () => const SizedBox(),
          ),
        ],
      ),
      body: countriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (countries) {
          final country = countries.where((c) => c.code == code).firstOrNull;

          if (country == null) {
            return const Center(child: Text('Country not found'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      country.flag,
                      height: 150,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.flag, size: 150),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    country.name,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
                Center(
                  child: Text(
                    country.officialName,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),
                _DetailRow(icon: Icons.location_city, label: 'Capital', value: country.capital),
                _DetailRow(icon: Icons.public, label: 'Region', value: '${country.region} (${country.subregion})'),
                _DetailRow(icon: Icons.people, label: 'Population', value: _formatNumber(country.population)),
                _DetailRow(icon: Icons.language, label: 'Languages', value: country.languages.join(', ')),
                _DetailRow(icon: Icons.monetization_on, label: 'Currency', value: country.currency),
                _DetailRow(icon: Icons.map, label: 'Continents', value: country.continents.join(', ')),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      context.push('/quiz?code=${country.code}');
                    },
                    icon: const Icon(Icons.quiz),
                    label: Text('Take a Quiz about ${country.name}'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                Text(value, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}