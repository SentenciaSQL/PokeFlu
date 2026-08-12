import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../pokemon/presentation/widgets/pokemon_image.dart';
import '../providers/generation_providers.dart';

class GenerationDetailsPage extends ConsumerWidget {
  const GenerationDetailsPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(generationDetailsProvider(id));

    return Scaffold(
      appBar: AppBar(
        title: Text('Generation ${generationRoman(id)}'),
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorState(
          message: e.toString(),
          onRetry: () => ref.invalidate(generationDetailsProvider(id)),
        ),
        data: (generation) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: generation.pokemonSpecies.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    '${generation.pokemonSpecies.length} Pokémon'
                    '${generation.mainRegion != null ? ' · ${capitalizeWords(generation.mainRegion!)}' : ''}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                );
              }
              final pokemon = generation.pokemonSpecies[index - 1];
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 4),
                leading: PokemonImage(
                  imageUrl: ApiConstants.officialArtworkUrl(pokemon.id),
                  size: 48,
                ),
                title: Text(capitalizeWords(pokemon.name)),
                subtitle: Text(formatPokedexNumber(pokemon.id)),
                onTap: () =>
                    context.push(AppRoutes.pokemonDetailsPath(pokemon.id)),
              );
            },
          );
        },
      ),
    );
  }
}

String generationRoman(int id) {
  const map = {
    1: 'I',
    2: 'II',
    3: 'III',
    4: 'IV',
    5: 'V',
    6: 'VI',
    7: 'VII',
    8: 'VIII',
    9: 'IX',
  };
  return map[id] ?? '$id';
}
