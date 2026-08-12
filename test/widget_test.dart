import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pokedex_flutter/core/constants/api_constants.dart';
import 'package:pokedex_flutter/core/network/network_providers.dart';
import 'package:pokedex_flutter/core/theme/app_theme.dart';
import 'package:pokedex_flutter/core/theme/theme_provider.dart';
import 'package:pokedex_flutter/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:pokedex_flutter/features/home/presentation/pages/home_page.dart';
import 'package:pokedex_flutter/features/pokemon/data/datasources/pokemon_local_datasource.dart';
import 'package:pokedex_flutter/features/pokemon/data/models/pokemon_details_model.dart';
import 'package:pokedex_flutter/features/pokemon/data/models/pokemon_list_item_model.dart';
import 'package:pokedex_flutter/features/pokemon/data/models/pokemon_species_model.dart';
import 'package:pokedex_flutter/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_flutter/features/pokemon/domain/usecases/pokemon_usecases.dart';
import 'package:pokedex_flutter/features/pokemon/presentation/providers/pokemon_list_provider.dart';
import 'package:pokedex_flutter/features/recent/presentation/providers/recent_provider.dart';

class MockGetPokemonList extends Mock implements GetPokemonList {}

class FakeLocalDataSource implements PokemonLocalDataSource {
  @override
  Future<void> cachePokemonDetails(PokemonDetailsModel details) async {}

  @override
  Future<void> cachePokemonList(
    String key,
    PokemonListResponseModel list,
  ) async {}

  @override
  Future<void> cacheSpecies(PokemonSpeciesModel species) async {}

  @override
  Future<void> cacheTypePokemon(
    String type,
    List<NamedApiResource> pokemon,
  ) async {}

  @override
  Future<void> clearNetworkCache() async {}

  @override
  Future<PokemonDetailsModel?> getCachedPokemonDetails(String nameOrId) async =>
      null;

  @override
  Future<PokemonListResponseModel?> getCachedPokemonList(String key) async =>
      null;

  @override
  Future<PokemonSpeciesModel?> getCachedSpecies(String nameOrId) async => null;

  @override
  Future<List<NamedApiResource>?> getCachedTypePokemon(String type) async =>
      null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Home page shows app name', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final mockGetList = MockGetPokemonList();

    when(
      () => mockGetList(
        offset: any(named: 'offset'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer(
      (_) async => const PokemonListPage(
        pokemon: [],
        totalCount: 0,
        offset: 0,
        limit: 20,
        hasMore: false,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          pokemonLocalDataSourceProvider.overrideWith(
            (ref) async => FakeLocalDataSource(),
          ),
          getPokemonListProvider.overrideWithValue(mockGetList),
          isOnlineProvider.overrideWithValue(true),
          recentlyViewedProvider.overrideWith(
            (ref) => Stream<List<FavoritePokemon>>.value(const []),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const PokedexHomePage(),
        ),
      ),
    );

    await tester.pump();
    expect(find.text(AppConstants.appName), findsOneWidget);
    await tester.pump();
  });
}
