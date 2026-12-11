import 'country_api.dart';
import 'country_model.dart';

class CountryRepository {
  final CountryApi _api;

  CountryRepository(this._api);

  Future<List<Country>> getCountries() async {
    return await _api.fetchCountries();
  }
}