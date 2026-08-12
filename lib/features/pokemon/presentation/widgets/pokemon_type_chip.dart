import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/helpers.dart';

class PokemonTypeChip extends StatelessWidget {
  const PokemonTypeChip({
    super.key,
    required this.type,
    this.compact = false,
  });

  final String type;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.typeColor(type);
    final onColor = AppColors.onTypeColor(type);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        capitalizeWords(type),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: onColor,
              fontWeight: FontWeight.w700,
              fontSize: compact ? 10 : 12,
            ),
      ),
    );
  }
}
