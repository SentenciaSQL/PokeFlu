# PokéFlu

A modern, portfolio-ready Pokédex mobile application built with Flutter 3+, Clean Architecture, and the [PokéAPI](https://pokeapi.co/).

## Project Description

**PokéFlu** lets users browse, search, filter, and explore Pokémon with rich detail screens, evolution chains, moves, favorites, offline caching, and Material 3 theming. The codebase is organized by feature with clear domain, data, and presentation layers.

## Features

- Responsive Pokédex grid with official artwork
- Infinite scroll pagination (page size 20)
- Pokémon details: types, height, weight, abilities, animated base stats
- Species info with legendary / mythical badges
- Debounced search by name or Pokédex number
- Type filters (all 18 types)
- Generations browser (I–IX)
- Evolution chains (including branching)
- Lazy-loaded ability & move details
- Moves explorer with search & pagination
- Sprite gallery with Normal / Shiny toggle
- Alternate forms from PokéAPI varieties
- Local favorites (Hive, offline-safe)
- Recently viewed Pokémon
- Side-by-side Pokémon comparison
- Random Pokémon
- Legendary / Mythical browsing
- Offline cache with connectivity-aware repository
- Bottom navigation (Pokédex, Favorites, Moves, Generations, Settings)
- Light / Dark / System theme persistence
- Shimmer loading, empty & error states with retry

## Screenshots

> Add screenshots under `docs/screenshots/` after capturing from a device or emulator:

- Home
- Pokémon details
- Evolution chains
- Dark mode
- Favorites
- Compare Pokémon
- Generations

Demo GIF placeholder: `docs/demo.gif`

## Architecture

Clean Architecture + feature-first folders:

- **Presentation** — pages, widgets, Riverpod providers
- **Domain** — entities, repository contracts, use cases
- **Data** — DTOs (Freezed + json_serializable), remote/local datasources, repository implementations

```text
lib/
├── core/           # theme, router, network, errors, shared widgets
├── features/
│   ├── pokemon/
│   ├── favorites/
│   ├── moves/
│   ├── generations/
│   ├── settings/
│   ├── compare/
│   └── recent/
└── main.dart
```

## Tech Stack

| Area | Packages |
|------|----------|
| UI | Flutter 3+, Material 3, cached_network_image, shimmer |
| State | flutter_riverpod |
| Navigation | go_router |
| Networking | dio, connectivity_plus |
| Models | freezed, json_serializable |
| Storage | hive / hive_flutter, shared_preferences |
| Testing | flutter_test, mocktail |

## Installation

```bash
git clone https://github.com/SentenciaSQL/pk-dex.git
cd pk-dex
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

## How to Run

```bash
flutter run
# or target a platform
flutter run -d chrome
flutter run -d android
```

## PokeAPI Information

All Pokémon data is provided by [PokéAPI](https://pokeapi.co/).

Base URL:

```text
https://pokeapi.co/api/v2/
```

Pokémon and Pokémon character names are trademarks of Nintendo.

## State Management

Riverpod `Provider`, `FutureProvider`, `StreamProvider`, and `StateNotifierProvider` drive feature state. List pagination distinguishes `initialLoading`, `loadingMore`, `success`, `paginationError`, and `error`. Search is debounced; ability/move details load lazily.

## Caching Strategy

On **first launch**, the app downloads the full Pokédex list + details into Hive and shows a progress screen. The same sync runs again automatically every **30 days** (in the background if cache already exists).

`PokemonRepositoryImpl` then prefers local data:

1. After a successful prefetch → serve list/details from Hive (fewer network requests)
2. If a requested item is missing locally and the device is online → fetch, cache, return
3. If offline → return Hive cache when available
4. Favorites & recently viewed persist independently
5. Settings → Clear network cache does **not** delete favorites (next launch re-downloads)
6. Settings → Update Pokédex now forces a full refresh

## Testing

```bash
flutter test
flutter analyze
```

Coverage includes helper/unit tests, DTO parsing, error mapping, and widget tests for cards, chips, stat bars, empty/error states.

## Future Improvements

- Full offline evolution-chain caching
- Advanced multi-type filters
- Accessibility audit & semantics pass
- Screenshot automation for CI
- Localization (i18n)

## Credits

- Data: [PokéAPI](https://pokeapi.co/)
- Artwork: Pokémon sprites hosted by the PokéAPI sprites repository
- Built with Flutter

---

**PokéFlu** — portfolio project demonstrating professional Flutter engineering practices.
