import 'package:flutter/material.dart';
import '/models/pokemon.dart';

class PokemonGrid extends StatelessWidget {
  final List<Pokemon> pokemons;
  final Function(Pokemon) onPokemonTap;

  const PokemonGrid({
    super.key,
    required this.pokemons,
    required this.onPokemonTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.9,
      ),
      itemCount: pokemons.length,
      itemBuilder: (context, index) {
        final pokemon = pokemons[index];
        return GestureDetector(
          onTap: () => onPokemonTap(pokemon),
          child: Card(
            color: Colors.red.shade50,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.white,
                      child: Image.network(
                        pokemon.imageUrl,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    pokemon.name.toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 0, 0)
                    ),
                  ),
                  Text(pokemon.types.join(', ')),
                  Text(pokemon.region),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
