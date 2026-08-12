import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../pokemon/presentation/providers/pokemon_list_provider.dart';
import '../../../pokemon/presentation/providers/pokemon_search_provider.dart';
import '../../../pokemon/presentation/widgets/pokemon_grid.dart';
import '../../../pokemon/presentation/widgets/pokemon_image.dart';
import '../../../pokemon/presentation/widgets/pokemon_search_bar.dart';
import '../../../pokemon/presentation/widgets/pokemon_type_filter.dart';
import '../../../recent/presentation/providers/recent_provider.dart';

class PokedexHomePage extends ConsumerWidget {
  const PokedexHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localAsync = ref.watch(pokemonLocalDataSourceProvider);

    return localAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: ErrorState(
          message: 'Failed to initialize local cache.',
          onRetry: () => ref.invalidate(pokemonLocalDataSourceProvider),
        ),
      ),
      data: (_) => const _PokedexHomeBody(),
    );
  }
}

class _PokedexHomeBody extends ConsumerStatefulWidget {
  const _PokedexHomeBody();

  @override
  ConsumerState<_PokedexHomeBody> createState() => _PokedexHomeBodyState();
}

class _PokedexHomeBodyState extends ConsumerState<_PokedexHomeBody> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      final state = ref.read(pokemonListProvider);
      if (state.status == PokemonListStatus.initialLoading &&
          state.pokemon.isEmpty) {
        ref.read(pokemonListProvider.notifier).loadInitial();
      }
    });
  }

  Future<void> _openRandom() async {
    try {
      final count =
          await ref.read(pokemonRepositoryProvider).getPokemonCount();
      final id = Random().nextInt(count.clamp(1, 1025)) + 1;
      if (!mounted) return;
      context.push(AppRoutes.pokemonDetailsPath(id));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open random Pokémon: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final listState = ref.watch(pokemonListProvider);
    final searchState = ref.watch(pokemonSearchProvider);
    final typeFilter = ref.watch(pokemonTypeFilterProvider);
    final showLegendary = ref.watch(legendaryFilterProvider);
    final showMythical = ref.watch(mythicalFilterProvider);
    final recentAsync = ref.watch(recentlyViewedProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Compare',
            onPressed: () => context.push(AppRoutes.compare),
            icon: const Icon(Icons.compare_arrows),
          ),
          IconButton(
            tooltip: 'Random Pokémon',
            onPressed: _openRandom,
            icon: const Icon(Icons.casino),
          ),
        ],
      ),
      body: Column(
        children: [
          const PokemonSearchBar(),
          const PokemonTypeFilter(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('Legendary'),
                  selected: showLegendary,
                  onSelected: (v) {
                    ref.read(legendaryFilterProvider.notifier).state = v;
                    if (v) {
                      ref.read(mythicalFilterProvider.notifier).state = false;
                    }
                  },
                ),
                FilterChip(
                  label: const Text('Mythical'),
                  selected: showMythical,
                  onSelected: (v) {
                    ref.read(mythicalFilterProvider.notifier).state = v;
                    if (v) {
                      ref.read(legendaryFilterProvider.notifier).state = false;
                    }
                  },
                ),
              ],
            ),
          ),
          if (searchState.query.isEmpty &&
              typeFilter == null &&
              !showLegendary &&
              !showMythical)
            recentAsync.maybeWhen(
              data: (recent) {
                if (recent.isEmpty) return const SizedBox.shrink();
                return SizedBox(
                  height: 140,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                        child: Text(
                          'Recently Viewed',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          scrollDirection: Axis.horizontal,
                          itemCount: recent.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final item = recent[index];
                            return InkWell(
                              onTap: () => context
                                  .push(AppRoutes.pokemonDetailsPath(item.id)),
                              child: SizedBox(
                                width: 88,
                                child: Column(
                                  children: [
                                    PokemonImage(
                                      imageUrl: item.imageUrl,
                                      size: 64,
                                    ),
                                    Text(
                                      capitalizeWords(item.name),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          Theme.of(context).textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
              orElse: () => const SizedBox.shrink(),
            ),
          Expanded(child: _buildBody(listState, searchState, typeFilter)),
        ],
      ),
    );
  }

  Widget _buildBody(
    PokemonListState listState,
    PokemonSearchState searchState,
    String? typeFilter,
  ) {
    final showLegendary = ref.watch(legendaryFilterProvider);
    final showMythical = ref.watch(mythicalFilterProvider);

    if (searchState.query.trim().isNotEmpty) {
      return _buildSearchBody(searchState);
    }

    if (typeFilter != null) {
      final async = ref.watch(pokemonByTypeProvider(typeFilter));
      return async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorState(
          message: e.toString(),
          onRetry: () => ref.invalidate(pokemonByTypeProvider(typeFilter)),
        ),
        data: (pokemon) {
          if (pokemon.isEmpty) {
            return const EmptyState(message: 'No Pokémon for this type.');
          }
          return PokemonGrid(pokemon: pokemon);
        },
      );
    }

    if (showLegendary) {
      final async = ref.watch(legendaryPokemonProvider);
      return async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorState(message: e.toString()),
        data: (pokemon) => PokemonGrid(pokemon: pokemon),
      );
    }

    if (showMythical) {
      final async = ref.watch(mythicalPokemonProvider);
      return async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorState(message: e.toString()),
        data: (pokemon) => PokemonGrid(pokemon: pokemon),
      );
    }

    switch (listState.status) {
      case PokemonListStatus.initialLoading:
        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = pokemonGridColumns(constraints.maxWidth);
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemCount: 8,
              itemBuilder: (_, __) => const LoadingPokemonCard(),
            );
          },
        );
      case PokemonListStatus.error:
        return ErrorState(
          message: listState.failure?.message ?? 'Something went wrong.',
          onRetry: () => ref.read(pokemonListProvider.notifier).loadInitial(),
        );
      case PokemonListStatus.success:
      case PokemonListStatus.loadingMore:
      case PokemonListStatus.paginationError:
        if (listState.pokemon.isEmpty) {
          return const EmptyState(message: 'No Pokémon found.');
        }
        return RefreshIndicator(
          onRefresh: () => ref.read(pokemonListProvider.notifier).refresh(),
          child: PokemonGrid(
            pokemon: listState.pokemon,
            hasMore: listState.hasMore,
            isLoadingMore: listState.isLoadingMore,
            bottomError: listState.paginationFailure?.message,
            onLoadMore: () =>
                ref.read(pokemonListProvider.notifier).loadMore(),
            onRetryPagination: () =>
                ref.read(pokemonListProvider.notifier).loadMore(),
          ),
        );
    }
  }

  Widget _buildSearchBody(PokemonSearchState searchState) {
    switch (searchState.status) {
      case SearchStatus.idle:
        return const EmptyState(message: 'Type a name or Pokédex number.');
      case SearchStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case SearchStatus.notFound:
        return const EmptyState(
          message: 'Pokémon not found.',
          icon: Icons.search_off,
        );
      case SearchStatus.error:
        return ErrorState(
          message: searchState.failure?.message ?? 'Something went wrong.',
        );
      case SearchStatus.success:
        final pokemon = searchState.result!;
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: 220,
              height: 280,
              child: PokemonCard(
                pokemon: pokemon,
                onTap: () =>
                    context.push(AppRoutes.pokemonDetailsPath(pokemon.id)),
              ),
            ),
          ),
        );
    }
  }
}
