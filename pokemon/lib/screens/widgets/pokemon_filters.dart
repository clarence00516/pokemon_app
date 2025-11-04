import 'package:flutter/material.dart';
import '/providers/app_provider.dart';

class PokemonFilters extends StatelessWidget {
  final AppProvider provider;
  const PokemonFilters({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search Pokémon...',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: provider.search,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: provider.selectedRegion,
                  decoration: const InputDecoration(labelText: 'Filter by Region'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All Regions')),
                    ...provider.getAllRegions().map(
                          (region) => DropdownMenuItem(
                            value: region,
                            child: Text(region),
                          ),
                        ),
                  ],
                  onChanged: provider.selectRegion,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: provider.selectedType,
                  decoration: const InputDecoration(labelText: 'Filter by Type'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All Types')),
                    ...provider.getAllTypes().map(
                          (type) => DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          ),
                        ),
                  ],
                  onChanged: provider.selectType,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
