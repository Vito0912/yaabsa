import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_user_dto.dart';

class StorytellerServerUsersService implements BackendServerUsersService {
  StorytellerServerUsersService({required this._client});

  final BackendDioClient _client;

  @override
  Future<List<ServerUserRecord>> listUsers() async {
    final dtos = await _client.requestObjectList<StorytellerServerUserDto>(
      '/api/v2/users',
      method: 'GET',
      fromJson: StorytellerServerUserDto.fromJson,
      noCache: true,
    );

    return List<ServerUserRecord>.unmodifiable([
      for (final dto in dtos)
        if (dto.id != null && dto.username != null)
          ServerUserRecord(
            id: dto.id!,
            username: dto.username!,
            name: dto.name,
            email: dto.email,
            permissions: dto.permissions,
          ),
    ]);
  }

  @override
  Future<void> updateUserPermissions({required String userId, required Map<String, bool> permissions}) async {
    await _client.request<dynamic>(
      '/api/v2/users/${Uri.encodeComponent(userId)}',
      method: 'PUT',
      data: <String, dynamic>{'permissions': permissions},
      noCache: true,
    );
  }

  @override
  Future<void> deleteUser(String userId) async {
    await _client.request<dynamic>('/api/v2/users/${Uri.encodeComponent(userId)}', method: 'DELETE', noCache: true);
  }
}
