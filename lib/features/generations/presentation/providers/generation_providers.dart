import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/network_providers.dart';
import '../../data/datasources/generation_remote_datasource.dart';
import '../../data/repositories/generation_repository_impl.dart';
import '../../domain/entities/generation.dart';

final generationRepositoryProvider = Provider<GenerationRepository>((ref) {
  return GenerationRepositoryImpl(
    GenerationRemoteDataSourceImpl(ref.watch(dioClientProvider)),
  );
});

final generationsProvider = Provider<List<GenerationSummary>>((ref) {
  return GenerationRepositoryImpl.summaries;
});

final generationDetailsProvider =
    FutureProvider.family<Generation, int>((ref, id) {
  return ref.watch(generationRepositoryProvider).getGeneration(id);
});
