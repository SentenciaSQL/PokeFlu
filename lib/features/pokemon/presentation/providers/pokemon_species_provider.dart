import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../domain/entities/pokemon_species.dart';
import 'pokemon_list_provider.dart';

final pokemonSpeciesProvider =
    FutureProvider.family<PokemonSpecies, String>((ref, id) async {
  ref.watch(pokemonLocalDataSourceProvider);
  try {
    return await ref.watch(pokemonRepositoryProvider).getPokemonSpecies(id);
  } catch (e) {
    throw mapExceptionToFailure(e);
  }
});

final evolutionChainProvider =
    FutureProvider.family((ref, String urlOrId) async {
  ref.watch(pokemonLocalDataSourceProvider);
  return ref.watch(pokemonRepositoryProvider).getEvolutionChain(urlOrId);
});
