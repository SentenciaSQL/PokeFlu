import 'package:flutter_test/flutter_test.dart';

import 'package:pokedex_flutter/core/errors/error_mapper.dart';
import 'package:pokedex_flutter/core/errors/exceptions.dart';
import 'package:pokedex_flutter/core/errors/failures.dart';
import 'package:pokedex_flutter/core/utils/helpers.dart';
import 'package:pokedex_flutter/features/pokemon/data/models/pokemon_details_model.dart';
import 'package:pokedex_flutter/features/pokemon/data/models/pokemon_list_item_model.dart';
import 'package:pokedex_flutter/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:pokedex_flutter/features/pokemon/domain/entities/pokemon.dart';

void main() {
  group('helpers', () {
    test('formatPokedexNumber pads ids', () {
      expect(formatPokedexNumber(1), '#0001');
      expect(formatPokedexNumber(25), '#0025');
      expect(formatPokedexNumber(150), '#0150');
    });

    test('capitalizeWords formats kebab names', () {
      expect(capitalizeWords('special-attack'), 'Special Attack');
      expect(capitalizeWords('pikachu'), 'Pikachu');
    });

    test('extractIdFromUrl parses pokeapi urls', () {
      expect(
        extractIdFromUrl('https://pokeapi.co/api/v2/pokemon/25/'),
        25,
      );
    });

    test('pokemonGridColumns is responsive', () {
      expect(pokemonGridColumns(360), 2);
      expect(pokemonGridColumns(700), 3);
      expect(pokemonGridColumns(1000), 4);
      expect(pokemonGridColumns(1300), 6);
    });
  });

  group('error mapping', () {
    test('maps exceptions to failures', () {
      expect(mapExceptionToFailure(const NetworkException()), isA<NetworkFailure>());
      expect(mapExceptionToFailure(const NotFoundException()), isA<NotFoundFailure>());
      expect(mapExceptionToFailure(const ServerException()), isA<ServerFailure>());
      expect(mapExceptionToFailure(const CacheException()), isA<CacheFailure>());
      expect(mapExceptionToFailure(Exception('x')), isA<UnknownFailure>());
    });
  });

  group('model parsing', () {
    test('parses pokemon list response', () {
      final model = PokemonListResponseModel.fromJson({
        'count': 1302,
        'next': 'https://pokeapi.co/api/v2/pokemon?offset=20&limit=20',
        'previous': null,
        'results': [
          {
            'name': 'bulbasaur',
            'url': 'https://pokeapi.co/api/v2/pokemon/1/',
          },
        ],
      });
      expect(model.count, 1302);
      expect(model.results.first.name, 'bulbasaur');
    });

    test('maps details model to entity', () {
      final model = PokemonDetailsModel.fromJson(_detailsJson);
      final entity = model.toEntity();
      expect(entity.id, 25);
      expect(entity.name, 'pikachu');
      expect(entity.types, ['electric']);
      expect(entity.stats.length, 6);
      expect(entity.imageUrl, contains('official-artwork'));
    });
  });

  group('FavoritePokemon', () {
    test('round-trips json', () {
      const fav = FavoritePokemon(
        id: 25,
        name: 'pikachu',
        imageUrl: 'https://example.com/pika.png',
        types: ['electric'],
      );
      final restored = FavoritePokemon.fromJson(fav.toJson());
      expect(restored, fav);
    });

    test('fromPokemon copies fields', () {
      const pokemon = Pokemon(
        id: 6,
        name: 'charizard',
        imageUrl: 'url',
        types: ['fire', 'flying'],
      );
      final fav = FavoritePokemon.fromPokemon(pokemon);
      expect(fav.id, 6);
      expect(fav.types, ['fire', 'flying']);
    });
  });
}

const _detailsJson = {
  'id': 25,
  'name': 'pikachu',
  'height': 4,
  'weight': 60,
  'base_experience': 112,
  'types': [
    {
      'slot': 1,
      'type': {'name': 'electric', 'url': 'https://pokeapi.co/api/v2/type/13/'},
    }
  ],
  'abilities': [
    {
      'ability': {
        'name': 'static',
        'url': 'https://pokeapi.co/api/v2/ability/9/',
      },
      'is_hidden': false,
      'slot': 1,
    }
  ],
  'stats': [
    {
      'base_stat': 35,
      'effort': 0,
      'stat': {'name': 'hp', 'url': 'https://pokeapi.co/api/v2/stat/1/'},
    },
    {
      'base_stat': 55,
      'effort': 0,
      'stat': {'name': 'attack', 'url': 'https://pokeapi.co/api/v2/stat/2/'},
    },
    {
      'base_stat': 40,
      'effort': 0,
      'stat': {'name': 'defense', 'url': 'https://pokeapi.co/api/v2/stat/3/'},
    },
    {
      'base_stat': 50,
      'effort': 0,
      'stat': {
        'name': 'special-attack',
        'url': 'https://pokeapi.co/api/v2/stat/4/',
      },
    },
    {
      'base_stat': 50,
      'effort': 0,
      'stat': {
        'name': 'special-defense',
        'url': 'https://pokeapi.co/api/v2/stat/5/',
      },
    },
    {
      'base_stat': 90,
      'effort': 2,
      'stat': {'name': 'speed', 'url': 'https://pokeapi.co/api/v2/stat/6/'},
    },
  ],
  'moves': [],
  'sprites': {
    'front_default':
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/25.png',
    'other': {
      'official-artwork': {
        'front_default':
            'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/25.png',
        'front_shiny':
            'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/shiny/25.png',
      }
    }
  },
  'forms': [],
  'species': {
    'name': 'pikachu',
    'url': 'https://pokeapi.co/api/v2/pokemon-species/25/',
  },
};
