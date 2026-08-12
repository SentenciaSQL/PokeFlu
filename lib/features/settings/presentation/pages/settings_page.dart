import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/cache/cache_policy.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../pokemon/presentation/providers/pokemon_list_provider.dart';
import '../../../pokemon/presentation/providers/prefetch_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final prefs = ref.watch(sharedPreferencesProvider);
    final lastSync = CachePolicy.lastSyncAt(prefs);
    final prefetch = ref.watch(prefetchProvider);
    final isDownloading = prefetch.status == PrefetchUiStatus.downloading;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const ListTile(
            title: Text('Theme'),
            subtitle: Text('Light, Dark, or System'),
          ),
          ...ThemeMode.values.map((mode) {
            final label = switch (mode) {
              ThemeMode.light => 'Light',
              ThemeMode.dark => 'Dark',
              ThemeMode.system => 'System',
            };
            return ListTile(
              title: Text(label),
              leading: Icon(
                themeMode == mode
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
              ),
              onTap: () =>
                  ref.read(themeModeProvider.notifier).setThemeMode(mode),
            );
          }),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.cloud_download_outlined),
            title: const Text('Pokédex cache'),
            subtitle: Text(
              lastSync == null
                  ? 'Not downloaded yet'
                  : 'Last update: ${_formatDate(lastSync)}\n'
                      'Auto-refresh every 30 days',
            ),
            isThreeLine: lastSync != null,
          ),
          ListTile(
            leading: isDownloading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            title: Text(isDownloading ? 'Downloading…' : 'Update Pokédex now'),
            subtitle: isDownloading && prefetch.total > 0
                ? Text('${prefetch.downloaded} / ${prefetch.total}')
                : const Text('Re-download all Pokémon data'),
            onTap: isDownloading
                ? null
                : () async {
                    await ref
                        .read(prefetchProvider.notifier)
                        .forceRefresh(blocking: false);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Pokédex cache updated')),
                      );
                    }
                  },
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text('Clear network cache'),
            subtitle: const Text('Favorites are kept · next launch re-downloads'),
            onTap: () async {
              try {
                await ref.read(pokemonRepositoryProvider).clearNetworkCache();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Cache cleared')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to clear cache: $e')),
                  );
                }
              }
            },
          ),
          const Divider(),
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, snapshot) {
              final version = snapshot.data?.version ?? '1.0.0';
              return ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('App version'),
                subtitle: Text(version),
              );
            },
          ),
          const ListTile(
            leading: Icon(Icons.public),
            title: Text('About'),
            subtitle: Text(
              'PokéFlu is a portfolio app demonstrating Clean Architecture, Riverpod, and PokeAPI integration.',
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(AppConstants.pokeApiAttribution),
          ),
        ],
      ),
    );
  }

  static String _formatDate(DateTime date) {
    final local = date.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}
