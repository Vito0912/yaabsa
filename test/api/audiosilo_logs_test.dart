import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AudioSilo exposes read-only log entries with structured attributes', () async {
    final dio = Dio();
    final requests = <RequestOptions>[];
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add(request);
          handler.resolve(
            Response(
              requestOptions: request,
              statusCode: 200,
              data: {
                'entries': [
                  {
                    'seq': 2,
                    'time': '2026-03-05T12:00:00Z',
                    'level': 'info',
                    'message': 'Scan complete',
                    'attrs': [
                      {'key': 'count', 'value': '12'},
                    ],
                  },
                ],
                'last_seq': 2,
                'truncated': false,
              },
            ),
          );
        },
      ),
    );
    final backend = AudioSiloBackend(dio: dio, baseUrl: 'https://example.test');
    addTearDown(backend.dispose);
    final reader = backend.libraries as BackendServerLogsReader;
    expect(reader, isNot(isA<BackendLogControl>()));
    expect(reader, isNot(isA<BackendServerLogsCleaner>()));
    final page = await reader.fetchLogs();
    expect(page.lines, ['2026-03-05T12:00:00Z [info] Scan complete count=12']);
    expect(page.availableDates, isEmpty);
    await expectLater(reader.fetchLogs(date: '2026-03-05'), throwsA(isA<BackendUnsupportedException>()));
    expect(requests.single.method, 'GET');
    expect(requests.single.path, '/api/v1/admin/logs');
  });
}
