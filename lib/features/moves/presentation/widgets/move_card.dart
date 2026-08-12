import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import '../../data/models/move_model.dart';
import '../../../pokemon/presentation/widgets/pokemon_type_chip.dart';

class MoveCard extends StatelessWidget {
  const MoveCard({super.key, required this.move, this.onTap});

  final MoveDetails move;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                capitalizeWords(move.name),
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  PokemonTypeChip(type: move.type),
                  Chip(label: Text(capitalizeWords(move.damageClass))),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Power: ${move.power ?? '—'} · Accuracy: ${move.accuracy ?? '—'} · PP: ${move.pp ?? '—'}',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AbilityCard extends StatelessWidget {
  const AbilityCard({
    super.key,
    required this.name,
    required this.description,
    this.isHidden = false,
  });

  final String name;
  final String description;
  final bool isHidden;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  capitalizeWords(name),
                  style: theme.textTheme.titleLarge,
                ),
              ),
              if (isHidden)
                Chip(
                  label: const Text('Hidden'),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(description, style: theme.textTheme.bodyLarge),
        ],
      ),
    );
  }
}
