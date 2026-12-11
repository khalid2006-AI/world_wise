
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../data/country_api.dart';
import '../data/country_model.dart';
import '../data/country_repository.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
});

final countryApiProvider = Provider<CountryApi>((ref) {
  return CountryApi(ref.watch(dioProvider));
});

final countryRepositoryProvider = Provider<CountryRepository>((ref) {
  return CountryRepository(ref.watch(countryApiProvider));
});

final countriesProvider = FutureProvider<List<Country>>((ref) {
  return ref.watch(countryRepositoryProvider).getCountries();
});
