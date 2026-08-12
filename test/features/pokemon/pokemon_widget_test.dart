import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pokedex_flutter/core/widgets/empty_state.dart';
import 'package:pokedex_flutter/core/widgets/error_state.dart';
import 'package:pokedex_flutter/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokedex_flutter/features/pokemon/presentation/widgets/pokemon_card.dart';
import 'package:pokedex_flutter/features/pokemon/presentation/widgets/pokemon_stat_bar.dart';
import 'package:pokedex_flutter/features/pokemon/presentation/widgets/pokemon_type_chip.dart';

void main() {
  testWidgets('PokemonTypeChip shows capitalized type', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: PokemonTypeChip(type: 'electric')),
      ),
    );
    expect(find.text('Electric'), findsOneWidget);
  });

  testWidgets('PokemonCard shows number, name and types', (tester) async {
    const pokemon = Pokemon(
      id: 1,
      name: 'bulbasaur',
      imageUrl: 'https://example.com/1.png',
      types: ['grass', 'poison'],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 200,
            height: 280,
            child: PokemonCard(pokemon: pokemon),
          ),
        ),
      ),
    );

    expect(find.text('#0001'), findsOneWidget);
    expect(find.text('Bulbasaur'), findsOneWidget);
    expect(find.textContaining('Grass'), findsWidgets);
  });

  testWidgets('PokemonStatBar shows label and value', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PokemonStatBar(
            stat: PokemonStat(name: 'hp', value: 45),
            animate: false,
          ),
        ),
      ),
    );
    expect(find.text('HP'), findsOneWidget);
    expect(find.text('45'), findsOneWidget);
  });

  testWidgets('ErrorState shows retry', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ErrorState(
            message: 'Unable to connect to the internet.',
            onRetry: () => tapped = true,
          ),
        ),
      ),
    );
    expect(find.text('Unable to connect to the internet.'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(tapped, isTrue);
  });

  testWidgets('EmptyState shows message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyState(message: 'No Pokémon found.'),
        ),
      ),
    );
    expect(find.text('No Pokémon found.'), findsOneWidget);
  });
}
