import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/helpers.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../pokemon/presentation/widgets/pokemon_type_chip.dart';
import '../providers/move_providers.dart';
import '../widgets/move_card.dart';

class MoveDetailsPage extends ConsumerWidget {
  const MoveDetailsPage({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(moveDetailsProvider(id));

    return Scaffold(
      appBar: AppBar(title: Text(capitalizeWords(id))),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorState(
          message: e.toString(),
          onRetry: () => ref.invalidate(moveDetailsProvider(id)),
        ),
        data: (move) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            MoveCard(move: move),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Details'),
            _row('Type', PokemonTypeChip(type: move.type)),
            _row('Category', Text(capitalizeWords(move.damageClass))),
            _row('Power', Text('${move.power ?? '—'}')),
            _row('Accuracy', Text('${move.accuracy ?? '—'}')),
            _row('PP', Text('${move.pp ?? '—'}')),
            if (move.learnMethod != null)
              _row('Learn method', Text(capitalizeWords(move.learnMethod!))),
            if (move.learnedLevel != null && move.learnedLevel! > 0)
              _row('Level', Text('${move.learnedLevel}')),
            if (move.effect != null) ...[
              const SizedBox(height: 12),
              const SectionHeader(title: 'Effect'),
              Text(move.effect!, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(String label, Widget value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label)),
          Expanded(child: value),
        ],
      ),
    );
  }
}
