import 'package:backend_storyteller/src/wire/storyteller_alignment_decisions_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_book_files_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_layout_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_logs_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_metadata_providers_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_settings_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_status_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_user_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Storyteller v3 wire DTOs', () {
    test('StorytellerStatusDto parses live status payload', () {
      final dto = StorytellerStatusDto.fromJson(<String, dynamic>{
        'uuid': 'c47a7309-74fd-4de9-8e2c-6b3c5b5d764c',
        'name': 'To read',
        'label': 'To read',
        'isDefault': true,
      });

      expect(dto.uuid, 'c47a7309-74fd-4de9-8e2c-6b3c5b5d764c');
      expect(dto.name, 'To read');
      expect(dto.label, 'To read');
      expect(dto.isDefault, isTrue);
    });

    test('StorytellerLogsResponseDto parses live logs payload', () {
      final dto = StorytellerLogsResponseDto.fromJson(<String, dynamic>{
        'lines': <String>['INFO started', 'WARN retry'],
        'date': '2026-12-24',
        'availableDates': <String>['2026-12-23', '2026-12-22'],
        'totalBytes': 121929,
      });

      expect(dto.lines, <String>['INFO started', 'WARN retry']);
      expect(dto.date, '2026-12-24');
      expect(dto.availableDates, <String>['2026-12-23', '2026-12-22']);
      expect(dto.totalBytes, 121929);
    });

    test('StorytellerServerUserDto parses live user payload', () {
      final dto = StorytellerServerUserDto.fromJson(<String, dynamic>{
        'id': '40616e5c-7fe5-42a5-a63e-d24400747b9b',
        'username': 'vito',
        'name': 'Vito',
        'email': 'vito@example.com',
        'permissions': <String, dynamic>{'bookRead': true, 'bookDelete': false},
      });

      expect(dto.id, '40616e5c-7fe5-42a5-a63e-d24400747b9b');
      expect(dto.username, 'vito');
      expect(dto.name, 'Vito');
      expect(dto.permissions, <String, bool>{'bookRead': true, 'bookDelete': false});
    });

    test('StorytellerHomeSectionDto and StorytellerSidebarSectionDto parse live layout', () {
      final home = StorytellerHomeSectionDto.fromJson(<String, dynamic>{
        'uuid': 'sec-1',
        'kind': 'hero',
        'enabled': true,
        'position': 1,
      });
      expect(home.uuid, 'sec-1');
      expect(home.enabled, isTrue);
      expect(home.position, 1);

      final sidebar = StorytellerSidebarSectionDto.fromJson(<String, dynamic>{
        'uuid': 'sb-1',
        'name': 'Main',
        'kind': 'main',
        'position': 0,
        'hidden': false,
        'items': <Map<String, dynamic>>[
          <String, dynamic>{'uuid': 'item-1', 'kind': 'builtin', 'builtinKey': 'home', 'position': 0, 'hidden': false},
        ],
      });
      expect(sidebar.name, 'Main');
      expect(sidebar.items, hasLength(1));
      expect(sidebar.items.first.builtinKey, 'home');
    });

    test('StorytellerSettingsDto and StorytellerOrphansDto parse live maintenance payloads', () {
      final settings = StorytellerSettingsDto.fromJson(<String, dynamic>{
        'libraryName': 'Home Library',
        'opdsEnabled': true,
        'opdsPageSize': 50,
        'parallelTranscodes': 2,
        'disablePasswordLogin': false,
      });
      expect(settings.libraryName, 'Home Library');
      expect(settings.opdsEnabled, isTrue);
      expect(settings.opdsPageSize, 50);

      final orphans = StorytellerOrphansDto.fromJson(<String, dynamic>{
        'folders': <String>['orphan-a'],
        'images': <String, dynamic>{'bytes': 1024, 'count': 3},
      });
      expect(orphans.folders, <String>['orphan-a']);
      expect(orphans.images.count, 3);
      expect(orphans.images.bytes, 1024);
    });

    test('StorytellerMetadataProvidersConfigDto parses live providers config', () {
      final config = StorytellerMetadataProvidersConfigDto.fromJson(<String, dynamic>{
        'available': true,
        'thresholds': <String, dynamic>{'audnexus': 'high', 'hardcover': 'high'},
      });
      expect(config.available, isTrue);
      expect(config.thresholds, <String, String>{'audnexus': 'high', 'hardcover': 'high'});
    });

    test('StorytellerTranscodedFileDto parses transcoded file entry', () {
      final file = StorytellerTranscodedFileDto.fromJson(<String, dynamic>{
        'name': 'track01.m4b',
        'duration': 90.5,
        'present': false,
      });
      expect(file.filename, 'track01.m4b');
      expect(file.duration, 90.5);
      expect(file.present, isFalse);
    });

    test('StorytellerAlignmentDecisionDto preserves judgments and audio ranges', () {
      final json = <String, dynamic>{
        'chapters': {'ch-1': 'approved', 'ch-2': 'excluded'},
        'audio': [
          {'track': 'part1.mp3', 'start': 1.5, 'end': null},
        ],
      };
      expect(StorytellerAlignmentDecisionDto.fromJson(json).toJson(), json);
    });
  });
}
