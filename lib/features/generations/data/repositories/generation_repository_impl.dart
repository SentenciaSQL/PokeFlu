import '../../domain/entities/generation.dart';
import '../datasources/generation_remote_datasource.dart';

abstract class GenerationRepository {
  Future<Generation> getGeneration(int id);
  Future<List<GenerationSummary>> getAllGenerations();
}

class GenerationSummary {
  const GenerationSummary({
    required this.id,
    required this.name,
    required this.roman,
  });

  final int id;
  final String name;
  final String roman;
}

class GenerationRepositoryImpl implements GenerationRepository {
  GenerationRepositoryImpl(this._remote);

  final GenerationRemoteDataSource _remote;

  static const summaries = [
    GenerationSummary(id: 1, name: 'Generation I', roman: 'I'),
    GenerationSummary(id: 2, name: 'Generation II', roman: 'II'),
    GenerationSummary(id: 3, name: 'Generation III', roman: 'III'),
    GenerationSummary(id: 4, name: 'Generation IV', roman: 'IV'),
    GenerationSummary(id: 5, name: 'Generation V', roman: 'V'),
    GenerationSummary(id: 6, name: 'Generation VI', roman: 'VI'),
    GenerationSummary(id: 7, name: 'Generation VII', roman: 'VII'),
    GenerationSummary(id: 8, name: 'Generation VIII', roman: 'VIII'),
    GenerationSummary(id: 9, name: 'Generation IX', roman: 'IX'),
  ];

  @override
  Future<Generation> getGeneration(int id) async {
    final model = await _remote.getGeneration(id);
    return model.toEntity();
  }

  @override
  Future<List<GenerationSummary>> getAllGenerations() async => summaries;
}
