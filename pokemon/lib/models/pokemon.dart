class Pokemon {
  final int id;
  final String name;
  final List<String> types;
  final List<String> weaknesses;
  final String description;
  final String region;
  final String pokeballRequired;
  final List<String> evolutions;
  final String imageUrl;
  final double height;
  final double weight;
  final String habitat;

  Pokemon({
    required this.id,
    required this.name,
    required this.types,
    required this.weaknesses,
    required this.description,
    required this.region,
    required this.pokeballRequired,
    required this.evolutions,
    required this.imageUrl,
    required this.height,
    required this.weight,
    required this.habitat,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      id: json['id'],
      name: json['name'],
      types: (json['types'] as List)
          .map((t) => t['type']['name'] as String)
          .toList(),
      weaknesses: [],
      description: '',
      region: 'Unknown',
      pokeballRequired: '',
      evolutions: [],
      imageUrl: json['sprites']['front_default'] ?? '',
      height: (json['height'] ?? 0).toDouble(),
      weight: (json['weight'] ?? 0).toDouble(),
      habitat: '',
    );
  }
}
