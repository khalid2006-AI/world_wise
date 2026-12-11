
class Country {
  final String name;
  final String officialName;
  final String code;
  final String flag;
  final String capital;
  final String region;
  final String subregion;
  final int population;
  final List<String> languages;
  final String currency;
  final List<String> continents;

  const Country({
    required this.name,
    required this.officialName,
    required this.code,
    required this.flag,
    required this.capital,
    required this.region,
    required this.subregion,
    required this.population,
    required this.languages,
    required this.currency,
    required this.continents,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    final nameData = json['name'] ?? {};
    final capitalData = json['capital'] ?? [];
    final languageData = json['languages'] ?? {};
    final currencyData = json['currencies'] ?? {};
    final flagData = json['flags'] ?? {};

    final currency = currencyData.values.isNotEmpty
        ? currencyData.values.first['name'] ?? 'Unknown'
        : 'Unknown';

    return Country(
      name: nameData['common'] ?? 'Unknown',
      officialName: nameData['official'] ?? 'Unknown',
      code: json['cca3'] ?? '',
      flag: flagData['png'] ?? '',
      capital: capitalData.isNotEmpty ? capitalData.first : 'Unknown',
      region: json['region'] ?? 'Unknown',
      subregion: json['subregion'] ?? 'Unknown',
      population: json['population'] ?? 0,
      languages: languageData.values.map<String>((e) => e.toString()).toList(),
      currency: currency,
      continents: List<String>.from(json['continents'] ?? []),
    );
  }
}
