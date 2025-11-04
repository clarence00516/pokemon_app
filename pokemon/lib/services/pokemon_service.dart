import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokemonService {
  static const String baseUrl = 'https://pokeapi.co/api/v2/pokemon';

  Future<List<Pokemon>> fetchAllPokemons(
      {int offset = 0, int limit = 2000}) async {
    try {
      final response =
          await http.get(Uri.parse('$baseUrl?offset=$offset&limit=$limit'));
      if (response.statusCode != 200) {
        throw Exception('Failed to load Pokémon list');
      }

      final List results = json.decode(response.body)['results'];
      final allPokemons = <Pokemon>[];

      // Parallel fetching in batches for speed
      const batchSize = 25;
      for (int i = 0; i < results.length; i += batchSize) {
        final batch = results.skip(i).take(batchSize);
        final futures =
            batch.map((r) => _fetchPokemonDetails(r['url'])).toList();
        final batchResults = await Future.wait(futures);
        allPokemons.addAll(batchResults.whereType<Pokemon>());
      }

      return allPokemons;
    } catch (e) {
      debugPrint('Error fetching Pokémon: $e');
      rethrow;
    }
  }

  Future<Pokemon?> _fetchPokemonDetails(String url) async {
    try {
      final res = await http.get(Uri.parse(url));
      if (res.statusCode != 200) return null;
      final data = json.decode(res.body);

      final id = data['id'];
      final name = data['name'];
      final imageUrl =
          data['sprites']['other']['official-artwork']['front_default'] ?? '';
      final height = (data['height'] ?? 0).toDouble() / 10; // meters
      final weight = (data['weight'] ?? 0).toDouble() / 10; // kilograms
      final types =
          (data['types'] as List).map((t) => t['type']['name'] as String).toList();

      final speciesUrl = data['species']['url'];
      final speciesData = await _fetchSpecies(speciesUrl);

      return Pokemon(
        id: id,
        name: name,
        imageUrl: imageUrl,
        types: types,
        region: speciesData['region'] ?? 'Unknown',
        weaknesses: const [],
        evolutions: const [],
        pokeballRequired: '',
        description: speciesData['description'] ?? 'No description available.',
        height: height,
        weight: weight,
        habitat: speciesData['habitat'] ?? 'Not yet discovered',
      );
    } catch (e) {
      debugPrint('Error loading Pokémon details: $e');
      return null;
    }
  }

  Future<Map<String, String>> _fetchSpecies(String speciesUrl) async {
    try {
      final res = await http.get(Uri.parse(speciesUrl));
      if (res.statusCode != 200) return {};
      final data = json.decode(res.body);

      final generation = data['generation']?['name'] ?? '';
      final region = _mapGenerationToRegion(generation);
      final habitat = data['habitat']?['name'] ?? 'Not yet Discovered';
      final flavorTextEntries = data['flavor_text_entries'] as List?;
      final description = flavorTextEntries
              ?.firstWhere(
                  (entry) => entry['language']['name'] == 'en',
                  orElse: () => {'flavor_text': 'No description available.'})[
                  'flavor_text']
              ?.replaceAll('\n', ' ')
              .replaceAll('\f', ' ') ??
          'No description available.';

      return {
        'region': region,
        'description': description,
        'habitat': habitat,
      };
    } catch (_) {
      return {};
    }
  }

  String _mapGenerationToRegion(String generation) {
    switch (generation) {
      case 'generation-i':
        return 'Kanto';
      case 'generation-ii':
        return 'Johto';
      case 'generation-iii':
        return 'Hoenn';
      case 'generation-iv':
        return 'Sinnoh';
      case 'generation-v':
        return 'Unova';
      case 'generation-vi':
        return 'Kalos';
      case 'generation-vii':
        return 'Alola';
      case 'generation-viii':
        return 'Galar';
      case 'generation-ix':
        return 'Paldea';
      default:
        return 'Not yet discovered';
    }
  }
}
