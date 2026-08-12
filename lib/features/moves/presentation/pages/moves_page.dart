import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../providers/move_providers.dart';

class MovesPage extends ConsumerWidget {
  const MovesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(movesListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Moves')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search moves by name',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) =>
                  ref.read(movesListProvider.notifier).onSearchChanged(v),
            ),
          ),
          Expanded(child: _body(context, ref, state)),
        ],
      ),
    );
  }

  Widget _body(BuildContext context, WidgetRef ref, MovesListState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.error != null && state.items.isEmpty) {
      return ErrorState(
        message: state.error!,
        onRetry: () => ref.read(movesListProvider.notifier).loadInitial(),
      );
    }
    if (state.items.isEmpty) {
      return const EmptyState(message: 'No moves found.');
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.pixels >= n.metrics.maxScrollExtent - 240) {
          ref.read(movesListProvider.notifier).loadMore();
        }
        return false;
      },
      child: ListView.builder(
        itemCount: state.items.length + (state.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= state.items.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final move = state.items[index];
          return ListTile(
            title: Text(capitalizeWords(move.name)),
            subtitle: Text('#${move.id}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.moveDetailsPath(move.name)),
          );
        },
      ),
    );
  }
}
