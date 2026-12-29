import 'package:backend_abs/src/wire/abs_media_item_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AbsLibraryItemsResponseDto series metadata parsing', () {
    test('parses media.metadata.series as a list of objects', () {
      final dto = AbsLibraryItemsResponseDto.fromJson(<String, dynamic>{
        'results': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'item-1',
            'mediaType': 'book',
            'media': <String, dynamic>{
              'metadata': <String, dynamic>{
                'title': 'Book One',
                'series': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 's1', 'name': 'Series A', 'sequence': '1'},
                ],
              },
            },
          },
        ],
        'total': 1,
        'limit': 20,
        'page': 0,
      });

      final series = dto.results.single.media?.metadata.series;
      expect(series, hasLength(1));
      expect(series!.single.id, 's1');
      expect(series.single.name, 'Series A');
      expect(series.single.sequence, '1');
    });

    test('parses media.metadata.series as a single Map<String, Object?>', () {
      final singleSeriesMap = <String, Object?>{'id': 's2', 'name': 'Series B', 'sequence': '2'};
      final dto = AbsLibraryItemsResponseDto.fromJson(<String, dynamic>{
        'results': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'item-2',
            'mediaType': 'book',
            'media': <String, dynamic>{
              'metadata': <String, dynamic>{'title': 'Book Two', 'series': singleSeriesMap},
            },
          },
        ],
        'total': 1,
        'limit': 20,
        'page': 0,
      });

      final series = dto.results.single.media?.metadata.series;
      expect(series, hasLength(1));
      expect(series!.single.id, 's2');
      expect(series.single.name, 'Series B');
      expect(series.single.sequence, '2');
    });

    test('parses media.metadata.series as null', () {
      final dto = AbsLibraryItemsResponseDto.fromJson(<String, dynamic>{
        'results': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'item-3',
            'mediaType': 'book',
            'media': <String, dynamic>{
              'metadata': <String, dynamic>{'title': 'Standalone Book', 'series': null},
            },
          },
        ],
        'total': 1,
        'limit': 20,
        'page': 0,
      });

      expect(dto.results.single.media?.metadata.series, isEmpty);
    });
  });
}
