import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final favoritesProvider = NotifierProvider<FavoritesNotifier, List<String>>(FavoritesNotifier.new);

class FavoritesNotifier extends Notifier<List<String>> {
  static const String _key = 'favorite_countries';
  bool _isLoaded = false;

  @override
  List<String> build() {
    _loadFavorites();
    return [];
  }

  Future<void> _loadFavorites() async {
    if (_isLoaded) return;
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key);
    if (saved != null) {
      state = saved;
    }
    _isLoaded = true;
  }

  Future<void> toggleFavorite(String countryCode) async {
    final prefs = await SharedPreferences.getInstance();

    if (state.contains(countryCode)) {
      state = state.where((code) => code != countryCode).toList();
    } else {
      state = [...state, countryCode];
    }

    await prefs.setStringList(_key, state);
  }

  bool isFavorite(String countryCode) {
    return state.contains(countryCode);
  }
}