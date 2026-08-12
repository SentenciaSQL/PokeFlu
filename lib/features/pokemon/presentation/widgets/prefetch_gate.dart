import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/widgets/error_state.dart';
import '../providers/pokemon_list_provider.dart';
import '../providers/prefetch_provider.dart';

/// Blocks the first launch until Pokédex data is downloaded.
/// Subsequent opens (or 30-day refreshes with existing cache) pass through.
class PrefetchGate extends ConsumerWidget {
  const PrefetchGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localAsync = ref.watch(pokemonLocalDataSourceProvider);

    return localAsync.when(
      loading: () => const _BootstrapScaffold(
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => _BootstrapScaffold(
        child: ErrorState(
          message: 'Failed to initialize local storage.',
          onRetry: () => ref.invalidate(pokemonLocalDataSourceProvider),
        ),
      ),
      data: (_) {
        final prefetch = ref.watch(prefetchProvider);

        switch (prefetch.status) {
          case PrefetchUiStatus.checking:
            return const _BootstrapScaffold(
              child: Center(child: CircularProgressIndicator()),
            );
          case PrefetchUiStatus.downloading:
            return _DownloadScreen(state: prefetch);
          case PrefetchUiStatus.error:
            return _BootstrapScaffold(
              child: ErrorState(
                message: prefetch.message ??
                    'Unable to download Pokédex data. Please try again.',
                onRetry: () => ref.read(prefetchProvider.notifier).retry(),
              ),
            );
          case PrefetchUiStatus.ready:
            return child;
        }
      },
    );
  }
}

class _BootstrapScaffold extends StatelessWidget {
  const _BootstrapScaffold({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: child));
  }
}

class _DownloadScreen extends StatelessWidget {
  const _DownloadScreen({required this.state});

  final PrefetchUiState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percent = (state.progress * 100).round();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.catching_pokemon,
                size: 72,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Text(
                AppConstants.appName,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Downloading Pokédex data for faster browsing.\n'
                'This only runs on first launch and every 30 days.',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              LinearProgressIndicator(value: state.total > 0 ? state.progress : null),
              const SizedBox(height: 12),
              Text(
                state.total > 0
                    ? '$percent% · ${state.downloaded} / ${state.total} Pokémon'
                    : 'Preparing download…',
                style: theme.textTheme.titleSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
