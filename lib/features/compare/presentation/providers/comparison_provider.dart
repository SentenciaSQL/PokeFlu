import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../pokemon/domain/entities/pokemon.dart';
import '../../../pokemon/presentation/providers/pokemon_list_provider.dart';

class PokemonComparison {
  const PokemonComparison({
    required this.left,
    required this.right,
  });

  final PokemonDetails left;
  final PokemonDetails right;
}

class ComparisonSelection {
  const ComparisonSelection({this.leftId, this.rightId});

  final String? leftId;
  final String? rightId;

  ComparisonSelection copyWith({String? leftId, String? rightId}) {
    return ComparisonSelection(
      leftId: leftId ?? this.leftId,
      rightId: rightId ?? this.rightId,
    );
  }
}

class ComparisonNotifier extends StateNotifier<ComparisonSelection> {
  ComparisonNotifier() : super(const ComparisonSelection());

  void setLeft(String id) => state = state.copyWith(leftId: id);
  void setRight(String id) => state = state.copyWith(rightId: id);
  void clear() => state = const ComparisonSelection();
}

final pokemonComparisonSelectionProvider =
    StateNotifierProvider<ComparisonNotifier, ComparisonSelection>((ref) {
  return ComparisonNotifier();
});

final pokemonComparisonProvider = FutureProvider<PokemonComparison?>((ref) async {
  final selection = ref.watch(pokemonComparisonSelectionProvider);
  if (selection.leftId == null || selection.rightId == null) return null;
  ref.watch(pokemonLocalDataSourceProvider);
  final repo = ref.watch(pokemonRepositoryProvider);
  final left = await repo.getPokemonDetails(selection.leftId!);
  final right = await repo.getPokemonDetails(selection.rightId!);
  return PokemonComparison(left: left, right: right);
});
