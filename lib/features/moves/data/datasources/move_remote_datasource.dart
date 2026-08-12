import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../../../pokemon/data/models/ability_model.dart';
import '../models/move_model.dart';

abstract class MoveRemoteDataSource {
  Future<MoveListResponseModel> getMoveList({
    required int offset,
    required int limit,
  });

  Future<MoveModel> getMove(String nameOrId);
}

class MoveRemoteDataSourceImpl implements MoveRemoteDataSource {
  MoveRemoteDataSourceImpl(this._client);

  final DioClient _client;

  @override
  Future<MoveListResponseModel> getMoveList({
    required int offset,
    required int limit,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiConstants.moveEndpoint,
      queryParameters: {'offset': offset, 'limit': limit},
    );
    return MoveListResponseModel.fromJson(response.data!);
  }

  @override
  Future<MoveModel> getMove(String nameOrId) async {
    final response = await _client.get<Map<String, dynamic>>(
      '${ApiConstants.moveEndpoint}/${nameOrId.toLowerCase()}',
    );
    return MoveModel.fromJson(response.data!);
  }
}

abstract class AbilityRemoteDataSource {
  Future<AbilityModel> getAbility(String nameOrId);
}

class AbilityRemoteDataSourceImpl implements AbilityRemoteDataSource {
  AbilityRemoteDataSourceImpl(this._client);

  final DioClient _client;

  @override
  Future<AbilityModel> getAbility(String nameOrId) async {
    final response = await _client.get<Map<String, dynamic>>(
      '${ApiConstants.abilityEndpoint}/${nameOrId.toLowerCase()}',
    );
    return AbilityModel.fromJson(response.data!);
  }
}
