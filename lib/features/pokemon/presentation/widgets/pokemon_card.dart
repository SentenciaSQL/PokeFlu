import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../../domain/entities/pokemon.dart';
import 'pokemon_image.dart';
import 'pokemon_type_chip.dart';

class PokemonCard extends StatelessWidget {
  const PokemonCard({
    super.key,
    required this.pokemon,
    this.onTap,
  });

  final Pokemon pokemon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
                theme.colorScheme.surface,
              ],
            ),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatPokedexNumber(pokemon.id),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  capitalizeWords(pokemon.name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                if (pokemon.types.isNotEmpty)
                  Text(
                    pokemon.types.map(capitalizeWords).join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: pokemon.types
                      .take(2)
                      .map((t) => PokemonTypeChip(type: t, compact: true))
                      .toList(),
                ),
                const Spacer(),
                Center(
                  child: PokemonImage(
                    imageUrl: pokemon.imageUrl,
                    heroTag: 'pokemon-image-${pokemon.id}',
                    size: 96,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoadingPokemonCard extends StatelessWidget {
  const LoadingPokemonCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context)
            .colorScheme
            .surfaceContainerHighest
            .withValues(alpha: 0.4),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerBox(width: 48, height: 12),
          SizedBox(height: 8),
          ShimmerBox(width: 90, height: 16),
          SizedBox(height: 8),
          ShimmerBox(width: 70, height: 18, borderRadius: 20),
          Spacer(),
          Center(child: ShimmerBox(width: 88, height: 88, borderRadius: 44)),
        ],
      ),
    );
  }
}
