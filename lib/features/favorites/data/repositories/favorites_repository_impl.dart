import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../pokemon/domain/entities/pokemon.dart';

class FavoritePokemon extends Equatable {
  const FavoritePokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
  });

  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;

  factory FavoritePokemon.fromPokemon(Pokemon pokemon) => FavoritePokemon(
        id: pokemon.id,
        name: pokemon.name,
        imageUrl: pokemon.imageUrl,
        types: pokemon.types,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'imageUrl': imageUrl,
        'types': types,
      };

  factory FavoritePokemon.fromJson(Map<String, dynamic> json) {
    return FavoritePokemon(
      id: json['id'] as int,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      types: (json['types'] as List<dynamic>).cast<String>(),
    );
  }

  Pokemon toPokemon() => Pokemon(
        id: id,
        name: name,
        imageUrl: imageUrl,
        types: types,
      );

  @override
  List<Object?> get props => [id, name, imageUrl, types];
}

abstract class FavoritesRepository {
  Future<List<FavoritePokemon>> getFavorites();
  Future<void> addFavorite(FavoritePokemon pokemon);
  Future<void> removeFavorite(int id);
  Future<bool> isFavorite(int id);
  Stream<List<FavoritePokemon>> watchFavorites();
}

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._box);

  final Box<String> _box;

  static Future<FavoritesRepositoryImpl> create() async {
    final box = await Hive.openBox<String>(StorageKeys.favoritesBox);
    return FavoritesRepositoryImpl(box);
  }

  List<FavoritePokemon> _readAll() {
    return _box.values
        .map(
          (raw) => FavoritePokemon.fromJson(
            jsonDecode(raw) as Map<String, dynamic>,
          ),
        )
        .toList()
      ..sort((a, b) => a.id.compareTo(b.id));
  }

  @override
  Future<List<FavoritePokemon>> getFavorites() async => _readAll();

  @override
  Future<void> addFavorite(FavoritePokemon pokemon) async {
    await _box.put(pokemon.id.toString(), jsonEncode(pokemon.toJson()));
  }

  @override
  Future<void> removeFavorite(int id) async {
    await _box.delete(id.toString());
  }

  @override
  Future<bool> isFavorite(int id) async => _box.containsKey(id.toString());

  @override
  Stream<List<FavoritePokemon>> watchFavorites() async* {
    yield _readAll();
    yield* _box.watch().map((_) => _readAll());
  }
}
