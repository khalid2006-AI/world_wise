import 'package:dio/dio.dart';
import 'country_model.dart';

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);
  @override
  String toString() => message;
}

class CountryApi {
  final Dio dio;
  CountryApi(this.dio);

  Future<List<Country>> fetchCountries() async {
    try {
      final response = await dio.get(
        'https://pw-d20261017a29.plainwork-apps.workers.dev/v3.1/all',
        queryParameters: {
          'fields': 'name,cca3,flags,capital,region,subregion,population,languages,currencies,continents',
        },
      );

      if (response.data is List) {
        final List data = response.data;
        final countries = data.map((item) => Country.fromJson(item)).toList();
        countries.sort((a, b) => a.name.compareTo(b.name));
        return countries;
      } else {
        throw const ApiException('Invalid data format received from server');
      }

    } on DioException catch (e) {

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw const ApiException('No internet connection. Please check your network.');
      } else if (e.response != null && e.response!.statusCode != null) {
        if (e.response!.statusCode! >= 500) {
          throw const ApiException('Server error. Please try again later.');
        }
        throw ApiException('Error: ${e.response!.statusCode}');
      } else {
        throw const ApiException('Something went wrong. Please try again.');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw const ApiException('An unexpected error occurred.');
    }
  }
}