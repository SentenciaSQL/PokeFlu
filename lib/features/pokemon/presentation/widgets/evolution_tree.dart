import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/helpers.dart';
import '../../domain/entities/evolution_chain.dart';
import 'pokemon_image.dart';

class EvolutionCard extends StatelessWidget {
  const EvolutionCard({
    super.key,
    required this.stage,
    this.requirement,
  });

  final EvolutionStage stage;
  final EvolutionRequirement? requirement;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push(AppRoutes.pokemonDetailsPath(stage.id)),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            PokemonImage(
              imageUrl: ApiConstants.officialArtworkUrl(stage.id),
              size: 72,
              heroTag: 'evo-${stage.id}-${stage.name}',
            ),
            const SizedBox(height: 4),
            Text(
              capitalizeWords(stage.name),
              style: Theme.of(context).textTheme.labelLarge,
              textAlign: TextAlign.center,
            ),
            if (requirement != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  requirement!.displayText,
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class EvolutionTree extends StatelessWidget {
  const EvolutionTree({super.key, required this.chain});

  final EvolutionChain chain;

  @override
  Widget build(BuildContext context) {
    return EvolutionStageWidget(stage: chain.chain, isRoot: true);
  }
}

class EvolutionStageWidget extends StatelessWidget {
  const EvolutionStageWidget({
    super.key,
    required this.stage,
    this.isRoot = false,
  });

  final EvolutionStage stage;
  final bool isRoot;

  @override
  Widget build(BuildContext context) {
    final children = stage.evolvesTo;

    return Column(
      children: [
        EvolutionCard(
          stage: stage,
          requirement: isRoot ? null : stage.requirement,
        ),
        if (children.isNotEmpty) ...[
          const Icon(Icons.arrow_downward, size: 20),
          if (children.length == 1)
            EvolutionStageWidget(stage: children.first)
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: children
                    .map(
                      (child) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: EvolutionStageWidget(stage: child),
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ],
    );
  }
}

/// Alias matching the phase naming.
typedef EvolutionChainView = EvolutionTree;
