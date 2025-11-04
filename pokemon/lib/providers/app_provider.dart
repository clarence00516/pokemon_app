import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../services/pokemon_service.dart';

class AppProvider extends ChangeNotifier {
  final PokemonService _pokemonService = PokemonService();
  List<Pokemon> _allPokemons = [];
  List<Pokemon> _filteredPokemons = [];

  String? selectedRegion;
  String? selectedType;
  String sortType = 'alphabetical';

  List<Pokemon> get filteredPokemons => _filteredPokemons;

  Future<void> loadAllPokemons({int offset = 0, int limit = 2000}) async {
    _allPokemons =
        await _pokemonService.fetchAllPokemons(offset: offset, limit: limit);
    _filteredPokemons = List.from(_allPokemons);
    notifyListeners();
  }

  void search(String query) {
    _filteredPokemons = _allPokemons
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    notifyListeners();
  }

  void selectRegion(String? region) {
    selectedRegion = region;
    _applyFilters();
  }

  void selectType(String? type) {
    selectedType = type;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredPokemons = _allPokemons.where((pokemon) {
      final regionMatch =
          selectedRegion == null || pokemon.region == selectedRegion;
      final typeMatch =
          selectedType == null || pokemon.types.contains(selectedType);
      return regionMatch && typeMatch;
    }).toList();
    notifyListeners();
  }

  List<String> getAllRegions() {
    return _allPokemons
        .map((p) => p.region)
        .toSet()
        .where((r) => r.isNotEmpty)
        .toList()
      ..sort();
  }

  List<String> getAllTypes() {
    return _allPokemons
        .expand((p) => p.types)
        .toSet()
        .toList()
      ..sort();
  }

  void setPokemons(List<Pokemon> pokemons) {
    _filteredPokemons = pokemons;
    notifyListeners();
  }
}
