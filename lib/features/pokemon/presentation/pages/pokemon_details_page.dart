import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../favorites/presentation/widgets/favorite_button.dart';
import '../../../moves/presentation/providers/move_providers.dart';
import '../../../moves/presentation/widgets/move_card.dart';
import '../../../recent/presentation/providers/recent_provider.dart';
import '../../domain/entities/pokemon.dart';
import '../providers/pokemon_list_provider.dart';
import '../providers/pokemon_species_provider.dart';
import '../widgets/evolution_tree.dart';
import '../widgets/pokemon_details_header.dart';
import '../widgets/pokemon_sprite_gallery.dart';
import '../widgets/pokemon_stat_bar.dart';
import '../widgets/pokemon_type_chip.dart';

class PokemonDetailsPage extends ConsumerStatefulWidget {
  const PokemonDetailsPage({super.key, required this.id});

  final String id;

  @override
  ConsumerState<PokemonDetailsPage> createState() => _PokemonDetailsPageState();
}

class _PokemonDetailsPageState extends ConsumerState<PokemonDetailsPage> {
  bool _abilitiesExpanded = false;
  AbilityRequest? _selectedAbility;
  bool _tracked = false;

  @override
  Widget build(BuildContext context) {
    final localAsync = ref.watch(pokemonLocalDataSourceProvider);

    return localAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: ErrorState(message: e.toString()),
      ),
      data: (_) {
        final detailsAsync = ref.watch(pokemonDetailsProvider(widget.id));
        return detailsAsync.when(
          loading: () => Scaffold(
            appBar: AppBar(),
            body: const Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Scaffold(
            appBar: AppBar(),
            body: ErrorState(
              message: e.toString(),
              onRetry: () =>
                  ref.invalidate(pokemonDetailsProvider(widget.id)),
            ),
          ),
          data: (details) {
            if (!_tracked) {
              _tracked = true;
              Future.microtask(() {
                ref
                    .read(recentlyViewedControllerProvider)
                    .track(details.toPokemon());
              });
            }
            return _PokemonDetailsView(
              details: details,
              abilitiesExpanded: _abilitiesExpanded,
              selectedAbility: _selectedAbility,
              onToggleAbilities: () {
                setState(() => _abilitiesExpanded = !_abilitiesExpanded);
              },
              onSelectAbility: (request) {
                setState(() => _selectedAbility = request);
              },
            );
          },
        );
      },
    );
  }
}

class _PokemonDetailsView extends ConsumerWidget {
  const _PokemonDetailsView({
    required this.details,
    required this.abilitiesExpanded,
    required this.selectedAbility,
    required this.onToggleAbilities,
    required this.onSelectAbility,
  });

  final PokemonDetails details;
  final bool abilitiesExpanded;
  final AbilityRequest? selectedAbility;
  final VoidCallback onToggleAbilities;
  final ValueChanged<AbilityRequest> onSelectAbility;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speciesAsync =
        ref.watch(pokemonSpeciesProvider(details.id.toString()));

    return Scaffold(
      appBar: AppBar(
        title: Text(capitalizeWords(details.name)),
        actions: [
          FavoriteButton(pokemon: details.toPokemon()),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            formatPokedexNumber(details.id),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(
            capitalizeWords(details.name),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: details.types.map((t) => PokemonTypeChip(type: t)).toList(),
          ),
          const SizedBox(height: 16),
          ShinyArtworkToggle(
            normalUrl: details.imageUrl,
            shinyUrl: details.shinyImageUrl,
            heroTag: 'pokemon-image-${details.id}',
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'About'),
          _InfoRow(label: 'Height', value: formatHeight(details.height)),
          _InfoRow(label: 'Weight', value: formatWeight(details.weight)),
          _InfoRow(label: 'Base EXP', value: '${details.baseExperience}'),
          const SizedBox(height: 16),
          SectionHeader(
            title: 'Abilities',
            trailing: TextButton(
              onPressed: onToggleAbilities,
              child: Text(abilitiesExpanded ? 'Hide' : 'Load details'),
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: details.abilities
                .map(
                  (a) => AbilityChip(
                    name: a.name,
                    isHidden: a.isHidden,
                    onTap: () {
                      onToggleAbilities();
                      onSelectAbility(
                        AbilityRequest(name: a.name, isHidden: a.isHidden),
                      );
                    },
                  ),
                )
                .toList(),
          ),
          if (abilitiesExpanded) ...[
            const SizedBox(height: 12),
            if (selectedAbility == null)
              ...details.abilities.map((a) {
                final request =
                    AbilityRequest(name: a.name, isHidden: a.isHidden);
                final async = ref.watch(abilityDetailsProvider(request));
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: async.when(
                    loading: () => const LinearProgressIndicator(),
                    error: (e, _) => Text('Failed to load ${a.name}'),
                    data: (ability) => AbilityCard(
                      name: ability.name,
                      description: ability.description,
                      isHidden: ability.isHidden,
                    ),
                  ),
                );
              })
            else
              ref.watch(abilityDetailsProvider(selectedAbility!)).when(
                    loading: () => const LinearProgressIndicator(),
                    error: (e, _) => Text(e.toString()),
                    data: (ability) => AbilityCard(
                      name: ability.name,
                      description: ability.description,
                      isHidden: ability.isHidden,
                    ),
                  ),
          ],
          const SizedBox(height: 16),
          const SectionHeader(title: 'Base Stats'),
          ...details.stats.map((s) => PokemonStatBar(stat: s)),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Species'),
          speciesAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Text(
              'Species info unavailable.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            data: (species) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  species.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (species.isLegendary)
                      const _Badge(
                        label: 'Legendary',
                        color: Color(0xFFFFB300),
                      ),
                    if (species.isMythical)
                      const _Badge(
                        label: 'Mythical',
                        color: Color(0xFFAB47BC),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                _InfoRow(
                  label: 'Generation',
                  value: species.generation != null
                      ? capitalizeWords(species.generation!)
                      : '—',
                ),
                _InfoRow(
                  label: 'Habitat',
                  value: species.habitat != null
                      ? capitalizeWords(species.habitat!)
                      : 'Unknown',
                ),
                _InfoRow(
                  label: 'Growth rate',
                  value: species.growthRate != null
                      ? capitalizeWords(species.growthRate!)
                      : '—',
                ),
                _InfoRow(
                  label: 'Capture rate',
                  value: '${species.captureRate}',
                ),
                _InfoRow(
                  label: 'Base happiness',
                  value: '${species.baseHappiness}',
                ),
                _InfoRow(
                  label: 'Gender',
                  value: formatGenderRate(species.genderRate),
                ),
                _InfoRow(
                  label: 'Egg groups',
                  value: species.eggGroups.isEmpty
                      ? '—'
                      : species.eggGroups.map(capitalizeWords).join(', '),
                ),
                if (species.evolutionChainUrl != null) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Evolution Chain'),
                  ref
                      .watch(
                        evolutionChainProvider(species.evolutionChainUrl!),
                      )
                      .when(
                        loading: () => const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (e, _) => Text('Evolution data unavailable.'),
                        data: (chain) => EvolutionTree(chain: chain),
                      ),
                ],
                if (species.varieties.length > 1) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Forms'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: species.varieties.map((v) {
                      final id = extractIdFromUrl(v.pokemonUrl);
                      return ActionChip(
                        label: Text(capitalizeWords(v.name)),
                        onPressed: id == null
                            ? null
                            : () => context.push(
                                  AppRoutes.pokemonDetailsPath(id),
                                ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Sprites'),
          PokemonSpriteGallery(
            sprites: details.sprites,
            fallbackId: details.id,
          ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Moves'),
          ...details.moves.take(40).map((move) {
            return ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(capitalizeWords(move.name)),
              subtitle: Text(
                [
                  if (move.learnMethod != null)
                    capitalizeWords(move.learnMethod!),
                  if (move.levelLearnedAt != null && move.levelLearnedAt! > 0)
                    'Lv ${move.levelLearnedAt}',
                ].join(' · '),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(AppRoutes.moveDetailsPath(move.name)),
            );
          }),
          if (details.moves.length > 40)
            Text(
              '+ ${details.moves.length - 40} more moves',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: theme.textTheme.titleSmall),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color),
      ),
    );
  }
}
