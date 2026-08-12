import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/compare/presentation/pages/pokemon_comparison_page.dart';
import '../../features/favorites/presentation/pages/favorites_page.dart';
import '../../features/generations/presentation/pages/generation_details_page.dart';
import '../../features/generations/presentation/pages/generations_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/moves/presentation/pages/move_details_page.dart';
import '../../features/moves/presentation/pages/moves_page.dart';
import '../../features/pokemon/presentation/pages/pokemon_details_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../widgets/offline_banner.dart';

/// Application route paths.
abstract final class AppRoutes {
  static const String home = '/';
  static const String pokemonDetails = '/pokemon/:id';
  static const String favorites = '/favorites';
  static const String moves = '/moves';
  static const String moveDetails = '/move/:id';
  static const String generations = '/generations';
  static const String generationDetails = '/generation/:id';
  static const String settings = '/settings';
  static const String compare = '/compare';

  static String pokemonDetailsPath(int id) => '/pokemon/$id';
  static String moveDetailsPath(Object id) => '/move/$id';
  static String generationDetailsPath(int id) => '/generation/$id';
}

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

GoRouter createAppRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _shellNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.home,
                name: 'home',
                builder: (context, state) => const PokedexHomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.favorites,
                name: 'favorites',
                builder: (context, state) => const FavoritesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.moves,
                name: 'moves',
                builder: (context, state) => const MovesPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.generations,
                name: 'generations',
                builder: (context, state) => const GenerationsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                name: 'settings',
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.pokemonDetails,
        name: 'pokemon-details',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PokemonDetailsPage(id: id);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.moveDetails,
        name: 'move-details',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return MoveDetailsPage(id: id);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.generationDetails,
        name: 'generation-details',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return GenerationDetailsPage(id: id);
        },
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.compare,
        name: 'compare',
        builder: (context, state) => const PokemonComparisonPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Not found')),
      body: Center(
        child: Text(state.error?.toString() ?? 'Page not found'),
      ),
    ),
  );
}

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(child: navigationShell),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.catching_pokemon_outlined),
            selectedIcon: Icon(Icons.catching_pokemon),
            label: 'Pokédex',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.flash_on_outlined),
            selectedIcon: Icon(Icons.flash_on),
            label: 'Moves',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_stories_outlined),
            selectedIcon: Icon(Icons.auto_stories),
            label: 'Gens',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
