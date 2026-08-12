import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/helpers.dart';
import '../../domain/entities/pokemon.dart';

class PokemonStatBar extends StatelessWidget {
  const PokemonStatBar({
    super.key,
    required this.stat,
    this.maxValue = 255,
    this.animate = true,
  });

  final PokemonStat stat;
  final int maxValue;
  final bool animate;

  static String labelFor(String name) {
    return switch (name) {
      'hp' => 'HP',
      'attack' => 'Attack',
      'defense' => 'Defense',
      'special-attack' => 'Sp. Atk',
      'special-defense' => 'Sp. Def',
      'speed' => 'Speed',
      _ => capitalizeWords(name),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ratio = (stat.value / maxValue).clamp(0.0, 1.0);
    final color = Color.lerp(
      AppColors.seedLight,
      const Color(0xFF2E7D32),
      ratio,
    )!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(
              labelFor(stat.name),
              style: theme.textTheme.labelLarge,
            ),
          ),
          SizedBox(
            width: 36,
            child: Text(
              '${stat.value}',
              style: theme.textTheme.labelLarge,
              textAlign: TextAlign.right,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: animate ? 0 : ratio, end: ratio),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) {
                  return LinearProgressIndicator(
                    value: value,
                    minHeight: 10,
                    backgroundColor:
                        theme.colorScheme.surfaceContainerHighest,
                    color: color,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
