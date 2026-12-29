import 'package:backend_core/backend_core.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yaabsa/database/app_database.dart';
import 'package:yaabsa/services/external_work_companion/audiosilo_meta_models.dart';
import 'package:yaabsa/services/external_work_companion/audiosilo_meta_service.dart';

void main() {
  group('ExternalWorkCompanionMode', () {
    test('round-trips known storage values and defaults to off', () {
      expect(ExternalWorkCompanionMode.fromStorageValue('off'), ExternalWorkCompanionMode.off);
      expect(ExternalWorkCompanionMode.fromStorageValue('onDetailOpen'), ExternalWorkCompanionMode.onDetailOpen);
      expect(ExternalWorkCompanionMode.fromStorageValue('onExpand'), ExternalWorkCompanionMode.onExpand);
      expect(ExternalWorkCompanionMode.fromStorageValue('unknown'), ExternalWorkCompanionMode.off);
      expect(ExternalWorkCompanionMode.fromStorageValue(null), ExternalWorkCompanionMode.off);
    });
  });

  group('AudioSiloMeta DTO parsing', () {
    test('parses match response with inlined work detail', () {
      final json = <String, dynamic>{
        'results': <Map<String, dynamic>>[
          <String, dynamic>{
            'kind': 'work',
            'id': 'dune',
            'title': 'Dune',
            'authors': <Map<String, dynamic>>[
              <String, dynamic>{'id': 'frank-herbert', 'name': 'Frank Herbert'},
            ],
            'language': 'en',
            'series': <String, dynamic>{'id': 'dune', 'name': 'Dune', 'position': '1'},
            'release_date': '1993',
            'cover_url': 'https://example.com/dune.jpg',
            'narrators': <Map<String, dynamic>>[
              <String, dynamic>{'id': 'simon-vance', 'name': 'Simon Vance'},
            ],
            'score': 92,
            'work': <String, dynamic>{
              'id': 'dune',
              'title': 'Dune',
              'language': 'en',
              'community_description': <String, dynamic>{
                'text': 'A desert planet saga.',
                'license': 'CC-BY-SA-4.0',
              },
              'characters': <Map<String, dynamic>>[
                <String, dynamic>{
                  'id': 'paul',
                  'name': 'Paul Atreides',
                  'role': 'protagonist',
                  'reveal': <String, dynamic>{'chapter': 1},
                  'description': 'Heir of House Atreides.',
                },
                <String, dynamic>{
                  'id': 'kynes',
                  'name': 'Liet-Kynes',
                  'reveal': <String, dynamic>{'chapter': 5},
                  'description': 'Imperial planetologist.',
                },
              ],
              'recaps': <Map<String, dynamic>>[
                <String, dynamic>{
                  'through': <String, dynamic>{'chapter': 1},
                  'scope': 'book',
                  'text': 'House Atreides prepares to leave Caladan.',
                },
                <String, dynamic>{
                  'through': <String, dynamic>{'chapter': 4},
                  'scope': 'book',
                  'text': 'Arrakis arrival.',
                },
              ],
              'recap_summary': <String, dynamic>{
                'in_short': 'Paul rises on Arrakis.',
                'ending': 'Paul challenges the Emperor.',
              },
            },
          },
        ],
      };

      final parsed = AudioSiloMetaWorkListResponseDto.fromJson(json);
      expect(parsed.results, hasLength(1));
      final candidate = parsed.results.single;
      expect(candidate.id, 'dune');
      expect(candidate.score, 92);
      expect(candidate.series?.position, '1');
      expect(candidate.work?.characters, hasLength(2));
      expect(candidate.work?.communityDescription?.license, 'CC-BY-SA-4.0');
    });
  });

  group('AudioSiloMetaService.mapToWorkCompanionMetadata', () {
    const detail = AudioSiloMetaWorkDetailDto(
      id: 'dune',
      title: 'Dune',
      communityDescription: AudioSiloMetaCommunityDescriptionDto(
        text: 'A spoiler-free community summary.',
        license: 'CC-BY-SA-4.0',
      ),
      characters: <AudioSiloMetaCharacterDto>[
        AudioSiloMetaCharacterDto(
          id: 'ch1',
          name: 'Paul',
          reveal: AudioSiloMetaPositionDto(chapter: 1),
        ),
        AudioSiloMetaCharacterDto(
          id: 'ch5',
          name: 'Kynes',
          reveal: AudioSiloMetaPositionDto(chapter: 5),
        ),
      ],
      recaps: <AudioSiloMetaRecapDto>[
        AudioSiloMetaRecapDto(through: AudioSiloMetaPositionDto(chapter: 1), scope: 'book', text: 'Ch 1 recap'),
        AudioSiloMetaRecapDto(through: AudioSiloMetaPositionDto(chapter: 4), scope: 'book', text: 'Ch 4 recap'),
      ],
      recapSummary: AudioSiloMetaRecapSummaryDto(inShort: 'Short', ending: 'Ending'),
    );

    test('filters characters, recaps, and summary when hiding spoilers', () {
      final mapped = AudioSiloMetaService.mapToWorkCompanionMetadata(
        detail,
        baseUrl: 'https://meta.audiosilo.app',
        hideSpoilers: true,
        currentChapter: 2,
      );

      expect(mapped.matched, isTrue);
      expect(mapped.characters.map((c) => c.id), <String>['ch1']);
      expect(mapped.recaps.map((r) => r.text), <String>['Ch 1 recap']);
      expect(mapped.recapSummary, isNull);
      expect(mapped.sourceUrl, 'https://meta.audiosilo.app/works/dune');
      expect(mapped.communityDescription, 'A spoiler-free community summary.');
    });

    test('includes all content when spoilers are shown or item is finished', () {
      final shown = AudioSiloMetaService.mapToWorkCompanionMetadata(
        detail,
        baseUrl: 'https://meta.audiosilo.app',
        hideSpoilers: false,
        currentChapter: 1,
      );
      expect(shown.characters, hasLength(2));
      expect(shown.recaps, hasLength(2));
      expect(shown.recapSummary?.ending, 'Ending');

      final finished = AudioSiloMetaService.mapToWorkCompanionMetadata(
        detail,
        baseUrl: 'https://meta.audiosilo.app',
        hideSpoilers: true,
        currentChapter: 1,
        isFinished: true,
      );
      expect(finished.characters, hasLength(2));
      expect(finished.recaps, hasLength(2));
      expect(finished.recapSummary?.inShort, 'Short');
    });
  });

  group('AudioSiloMetaService.resolveCurrentChapterNumber', () {
    const chapters = <MediaChapter>[
      MediaChapter(id: 0, title: 'Ch 1', startSeconds: 0, endSeconds: 100),
      MediaChapter(id: 1, title: 'Ch 2', startSeconds: 100, endSeconds: 250),
      MediaChapter(id: 2, title: 'Ch 3', startSeconds: 250, endSeconds: 400),
    ];

    test('maps listening time to 1-based chapter ordinal', () {
      expect(
        AudioSiloMetaService.resolveCurrentChapterNumber(
          chapters: chapters,
          currentTimeSeconds: 0,
          isFinished: false,
        ),
        0,
      );
      expect(
        AudioSiloMetaService.resolveCurrentChapterNumber(
          chapters: chapters,
          currentTimeSeconds: 50,
          isFinished: false,
        ),
        1,
      );
      expect(
        AudioSiloMetaService.resolveCurrentChapterNumber(
          chapters: chapters,
          currentTimeSeconds: 100,
          isFinished: false,
        ),
        2,
      );
      expect(
        AudioSiloMetaService.resolveCurrentChapterNumber(
          chapters: chapters,
          currentTimeSeconds: 999,
          isFinished: false,
        ),
        3,
      );
      expect(
        AudioSiloMetaService.resolveCurrentChapterNumber(
          chapters: chapters,
          currentTimeSeconds: 50,
          isFinished: true,
        ),
        isNull,
      );
    });
  });

  group('ExternalWorkMatches Drift table', () {
    late AppDatabase db;

    setUp(() {
      db = AppDatabase.connect(DatabaseConnection(NativeDatabase.memory()));
    });

    tearDown(() async {
      await db.close();
    });

    test('supports upsert, dismiss, and delete round-trip', () async {
      expect(await db.getExternalWorkMatch(userId: 'u1', itemId: 'i1'), isNull);

      await db.upsertExternalWorkMatch(userId: 'u1', itemId: 'i1', workId: 'dune', status: 'auto');
      final autoEntry = await db.getExternalWorkMatch(userId: 'u1', itemId: 'i1');
      expect(autoEntry?.workId, 'dune');
      expect(autoEntry?.status, 'auto');

      await db.upsertExternalWorkMatch(userId: 'u1', itemId: 'i1', workId: 'dune-messiah', status: 'confirmed');
      final confirmed = await db.getExternalWorkMatch(userId: 'u1', itemId: 'i1');
      expect(confirmed?.workId, 'dune-messiah');
      expect(confirmed?.status, 'confirmed');

      await db.upsertExternalWorkMatch(userId: 'u1', itemId: 'i1', workId: null, status: 'dismissed');
      final dismissed = await db.getExternalWorkMatch(userId: 'u1', itemId: 'i1');
      expect(dismissed?.workId, isNull);
      expect(dismissed?.status, 'dismissed');

      await db.deleteExternalWorkMatch(userId: 'u1', itemId: 'i1');
      expect(await db.getExternalWorkMatch(userId: 'u1', itemId: 'i1'), isNull);
    });
  });
}
