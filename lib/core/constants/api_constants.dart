/// API and app-wide constants.
abstract final class ApiConstants {
  static const String baseUrl = 'https://pokeapi.co/api/v2/';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 20);
  static const int defaultPageSize = 20;
  static const int maxRecentlyViewed = 15;

  static const String pokemonEndpoint = 'pokemon';
  static const String pokemonSpeciesEndpoint = 'pokemon-species';
  static const String typeEndpoint = 'type';
  static const String generationEndpoint = 'generation';
  static const String evolutionChainEndpoint = 'evolution-chain';
  static const String abilityEndpoint = 'ability';
  static const String moveEndpoint = 'move';

  static String officialArtworkUrl(int id) =>
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

  static String officialArtworkShinyUrl(int id) =>
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/shiny/$id.png';

  static String spriteUrl(int id) =>
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';
}

abstract final class StorageKeys {
  static const String themeMode = 'theme_mode';
  static const String favoritesBox = 'favorites';
  static const String recentlyViewedBox = 'recently_viewed';
  static const String pokemonCacheBox = 'pokemon_cache';
  static const String speciesCacheBox = 'species_cache';
  static const String listCacheBox = 'list_cache';
  /// ISO-8601 timestamp of the last full Pokédex prefetch.
  static const String lastDataSync = 'last_data_sync';
}

abstract final class AppConstants {
  static const String appName = 'PokéFlu';
  static const String pokeApiAttribution =
      'Pokémon data provided by PokéAPI (https://pokeapi.co). '
      'Pokémon and Pokémon character names are trademarks of Nintendo.';
}
