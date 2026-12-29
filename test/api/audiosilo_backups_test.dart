import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('an accepted backup job never returns a previous archive as its result', () async {
    final requests = <String>[];
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add('${request.method} ${request.path}');
          handler.resolve(
            Response(
              requestOptions: request,
              statusCode: request.method == 'POST' ? 202 : 200,
              data: {
                'backups': [
                  {'name': 'old.zip', 'size': 42, 'created_at': '2026-01-01T00:00:00Z', 'kind': 'manual'},
                ],
                'status': {'running': true},
                'restore': {'pending': null, 'last': null},
              },
            ),
          );
        },
      ),
    );
    final backend = AudioSiloBackend(dio: dio, baseUrl: 'https://example.test');
    addTearDown(backend.dispose);
    final service = backend.serverBackups!;

    expect(await service.createBackup(), isNull);
    expect(requests, ['POST /api/v1/admin/backups']);
    final backups = await service.listBackups();
    expect(backups.single.filename, 'old.zip');
    expect(backups.single.sizeBytes, 42);
    expect(backups.single.createdAtEpochMs, DateTime.utc(2026).millisecondsSinceEpoch);
  });
}
