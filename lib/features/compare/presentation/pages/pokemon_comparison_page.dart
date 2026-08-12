import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/helpers.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../pokemon/domain/entities/pokemon.dart';
import '../../../pokemon/presentation/widgets/pokemon_image.dart';
import '../providers/comparison_provider.dart';

class PokemonComparisonPage extends ConsumerStatefulWidget {
  const PokemonComparisonPage({super.key});

  @override
  ConsumerState<PokemonComparisonPage> createState() =>
      _PokemonComparisonPageState();
}

class _PokemonComparisonPageState extends ConsumerState<PokemonComparisonPage> {
  final _leftController = TextEditingController();
  final _rightController = TextEditingController();

  @override
  void dispose() {
    _leftController.dispose();
    _rightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final comparisonAsync = ref.watch(pokemonComparisonProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Compare Pokémon')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _leftController,
                  decoration: const InputDecoration(labelText: 'Pokémon A'),
                  onSubmitted: (v) => ref
                      .read(pokemonComparisonSelectionProvider.notifier)
                      .setLeft(v.trim().toLowerCase()),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _rightController,
                  decoration: const InputDecoration(labelText: 'Pokémon B'),
                  onSubmitted: (v) => ref
                      .read(pokemonComparisonSelectionProvider.notifier)
                      .setRight(v.trim().toLowerCase()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () {
              ref
                  .read(pokemonComparisonSelectionProvider.notifier)
                  .setLeft(_leftController.text.trim().toLowerCase());
              ref
                  .read(pokemonComparisonSelectionProvider.notifier)
                  .setRight(_rightController.text.trim().toLowerCase());
            },
            child: const Text('Compare'),
          ),
          const SizedBox(height: 24),
          comparisonAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => ErrorState(message: e.toString()),
            data: (comparison) {
              if (comparison == null) {
                return const Text('Enter two Pokémon names or IDs to compare.');
              }
              return _ComparisonResult(comparison: comparison);
            },
          ),
        ],
      ),
    );
  }
}

class _ComparisonResult extends StatelessWidget {
  const _ComparisonResult({required this.comparison});

  final PokemonComparison comparison;

  @override
  Widget build(BuildContext context) {
    final left = comparison.left;
    final right = comparison.right;

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _header(left)),
            Expanded(child: _header(right)),
          ],
        ),
        const SizedBox(height: 16),
        ..._statRows(left, right),
        _metricRow('Height', formatHeight(left.height), formatHeight(right.height), left.height, right.height),
        _metricRow('Weight', formatWeight(left.weight), formatWeight(right.weight), left.weight, right.weight),
      ],
    );
  }

  Widget _header(PokemonDetails details) {
    return Column(
      children: [
        PokemonImage(imageUrl: details.imageUrl, size: 96),
        Text(capitalizeWords(details.name)),
      ],
    );
  }

  List<Widget> _statRows(PokemonDetails left, PokemonDetails right) {
    final names = left.stats.map((s) => s.name).toList();
    return names.map((name) {
      final lv = left.stats.firstWhere((s) => s.name == name).value;
      final rv = right.stats.firstWhere(
        (s) => s.name == name,
        orElse: () => const PokemonStat(name: '', value: 0),
      ).value;
      return _metricRow(
        pokemonStatBarLabel(name),
        '$lv',
        '$rv',
        lv,
        rv,
      );
    }).toList();
  }

  Widget _metricRow(
    String label,
    String leftText,
    String rightText,
    num leftValue,
    num rightValue,
  ) {
    final leftWins = leftValue > rightValue;
    final rightWins = rightValue > leftValue;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  leftText,
                  style: TextStyle(
                    fontWeight: leftWins ? FontWeight.w800 : FontWeight.w400,
                    color: leftWins ? Colors.green : null,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  rightText,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontWeight: rightWins ? FontWeight.w800 : FontWeight.w400,
                    color: rightWins ? Colors.green : null,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String pokemonStatBarLabel(String name) {
  return switch (name) {
    'hp' => 'HP',
    'attack' => 'Attack',
    'defense' => 'Defense',
    'special-attack' => 'Special Attack',
    'special-defense' => 'Special Defense',
    'speed' => 'Speed',
    _ => capitalizeWords(name),
  };
}
