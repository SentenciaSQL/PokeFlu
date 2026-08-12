import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/helpers.dart';
import '../providers/pokemon_search_provider.dart';
import 'pokemon_type_chip.dart';

class PokemonTypeFilter extends ConsumerWidget {
  const PokemonTypeFilter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(pokemonTypeFilterProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          OutlinedButton.icon(
            onPressed: () => _openSheet(context, ref),
            icon: const Icon(Icons.filter_list),
            label: Text(
              selected == null ? 'Filter type' : capitalizeWords(selected),
            ),
          ),
          if (selected != null) ...[
            const SizedBox(width: 8),
            PokemonTypeChip(type: selected),
            IconButton(
              tooltip: 'Clear filter',
              onPressed: () =>
                  ref.read(pokemonTypeFilterProvider.notifier).clear(),
              icon: const Icon(Icons.clear),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _openSheet(BuildContext context, WidgetRef ref) async {
    final selected = ref.read(pokemonTypeFilterProvider);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filter by type',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: selected == null,
                      onSelected: (_) {
                        ref.read(pokemonTypeFilterProvider.notifier).clear();
                        Navigator.pop(context);
                      },
                    ),
                    ...PokemonTypeFilterNotifier.types.map((type) {
                      return FilterChip(
                        label: Text(capitalizeWords(type)),
                        selected: selected == type,
                        avatar: PokemonTypeChip(type: type, compact: true),
                        onSelected: (_) {
                          ref
                              .read(pokemonTypeFilterProvider.notifier)
                              .select(type);
                          Navigator.pop(context);
                        },
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
