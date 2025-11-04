import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '/models/pokemon.dart';
import 'widgets/pokemon_filters.dart';
import 'widgets/pokemon_grid.dart';
import 'widgets/pokemon_details.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentPage = 0;
  static const int _limit = 24;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPokemons();
  }

  Future<void> _loadPokemons() async {
    final provider = Provider.of<AppProvider>(context, listen: false);
    setState(() => _isLoading = true);

    if (provider.filteredPokemons.isEmpty) {
      await provider.loadAllPokemons();
    }

    setState(() => _isLoading = false);
  }

  void _nextPage() => setState(() => _currentPage++);
  void _previousPage() {
    if (_currentPage > 0) setState(() => _currentPage--);
  }

  void _showPokemonDetails(Pokemon pokemon) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => PokemonDetails(pokemon: pokemon),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final pokemons = provider.filteredPokemons;

    final start = _currentPage * _limit;
    final end = start + _limit;
    final displayedPokemons =
        pokemons.sublist(start, end > pokemons.length ? pokemons.length : end);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('POKEDEX LITE'),
        backgroundColor: const Color.fromARGB(255, 214, 0, 0),
        centerTitle: true,
      ),
      body: Column(
        children: [
          PokemonFilters(provider: provider),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : PokemonGrid(
                    pokemons: displayedPokemons,
                    onPokemonTap: _showPokemonDetails,
                  ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _currentPage > 0 ? _previousPage : null,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 255, 255, 255)),
                  child: const Text('Previous'),
                ),
                const SizedBox(width: 12),
                Text('Page ${_currentPage + 1}'),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed:
                      displayedPokemons.length == _limit ? _nextPage : null,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 255, 255, 255)),
                  child: const Text('Next'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
