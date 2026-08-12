import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/generation_model.dart';

abstract class GenerationRemoteDataSource {
  Future<GenerationModel> getGeneration(int id);
}

class GenerationRemoteDataSourceImpl implements GenerationRemoteDataSource {
  GenerationRemoteDataSourceImpl(this._client);

  final DioClient _client;

  @override
  Future<GenerationModel> getGeneration(int id) async {
    final response = await _client.get<Map<String, dynamic>>(
      '${ApiConstants.generationEndpoint}/$id',
    );
    return GenerationModel.fromJson(response.data!);
  }
}
