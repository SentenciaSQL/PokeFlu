import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/utils/helpers.dart';
import '../../domain/entities/pokemon.dart';
import 'pokemon_card.dart';

export 'pokemon_card.dart';

class PokemonGrid extends StatelessWidget {
  const PokemonGrid({
    super.key,
    required this.pokemon,
    this.controller,
    this.onLoadMore,
    this.isLoadingMore = false,
    this.hasMore = false,
    this.bottomError,
    this.onRetryPagination,
  });

  final List<Pokemon> pokemon;
  final ScrollController? controller;
  final VoidCallback? onLoadMore;
  final bool isLoadingMore;
  final bool hasMore;
  final String? bottomError;
  final VoidCallback? onRetryPagination;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = pokemonGridColumns(constraints.maxWidth);
        final itemCount = pokemon.length +
            (isLoadingMore || bottomError != null || hasMore ? 1 : 0);

        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 320) {
              onLoadMore?.call();
            }
            return false;
          },
          child: GridView.builder(
            controller: controller,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemCount: itemCount,
            itemBuilder: (context, index) {
              if (index >= pokemon.length) {
                if (bottomError != null) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          bottomError!,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        TextButton(
                          onPressed: onRetryPagination,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              final item = pokemon[index];
              return PokemonCard(
                pokemon: item,
                onTap: () => context.push(AppRoutes.pokemonDetailsPath(item.id)),
              );
            },
          ),
        );
      },
    );
  }
}
