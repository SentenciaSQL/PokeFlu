import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import 'pokemon_image.dart';
import 'pokemon_type_chip.dart';

class PokemonDetailsHeader extends StatelessWidget {
  const PokemonDetailsHeader({
    super.key,
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    this.trailing,
  });

  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formatPokedexNumber(id),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    capitalizeWords(name),
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        types.map((t) => PokemonTypeChip(type: t)).toList(),
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
        const SizedBox(height: 16),
        PokemonImage(
          imageUrl: imageUrl,
          heroTag: 'pokemon-image-$id',
          size: 220,
        ),
      ],
    );
  }
}

class AbilityChip extends StatelessWidget {
  const AbilityChip({
    super.key,
    required this.name,
    this.isHidden = false,
    this.onTap,
  });

  final String name;
  final bool isHidden;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ActionChip(
      onPressed: onTap,
      avatar: Icon(
        isHidden ? Icons.visibility_off : Icons.auto_awesome,
        size: 16,
      ),
      label: Text(
        '${capitalizeWords(name)}${isHidden ? ' (Hidden)' : ''}',
        style: theme.textTheme.labelLarge,
      ),
    );
  }
}
