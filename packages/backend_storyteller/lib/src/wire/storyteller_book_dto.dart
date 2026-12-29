import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_json_helpers.dart';
import 'package:backend_storyteller/src/wire/storyteller_position_dto.dart';
import 'package:backend_storyteller/src/wire/storyteller_status_dto.dart';

class StorytellerPersonDto {
  const StorytellerPersonDto({this.id, required this.name, this.role});

  factory StorytellerPersonDto.fromDynamic(Object? raw) {
    final map = jsonMapFromDynamic(raw);
    return StorytellerPersonDto(
      id: jsonNonEmptyString(map['uuid']),
      name: jsonNonEmptyString(map['name']) ?? '',
      role: jsonNonEmptyString(map['role']),
    );
  }

  final String? id;
  final String name;
  final String? role;
}

class StorytellerSeriesDto {
  const StorytellerSeriesDto({this.id, required this.name, this.sequence});

  factory StorytellerSeriesDto.fromDynamic(Object? raw) {
    final map = jsonMapFromDynamic(raw);
    return StorytellerSeriesDto(
      id: jsonNonEmptyString(map['uuid']),
      name: jsonNonEmptyString(map['name']) ?? '',
      sequence: jsonStringFromDynamic(map['position']),
    );
  }

  final String? id;
  final String name;
  final String? sequence;
}

class StorytellerCollectionDto {
  const StorytellerCollectionDto({required this.id, required this.name, this.description});

  factory StorytellerCollectionDto.fromJson(Map<String, dynamic> json) {
    final id = jsonNonEmptyString(json['uuid']) ?? '';
    return StorytellerCollectionDto(
      id: id,
      name: jsonNonEmptyString(json['name']) ?? id,
      description: jsonNonEmptyString(json['description']),
    );
  }

  final String id;
  final String name;
  final String? description;
}

class StorytellerBookDto {
  const StorytellerBookDto({
    required this.uuid,
    required this.title,
    this.subtitle,
    this.description,
    this.language,
    this.publisher,
    this.publicationDate,
    this.durationSeconds,
    this.authors = const <StorytellerPersonDto>[],
    this.narrators = const <StorytellerPersonDto>[],
    this.series = const <StorytellerSeriesDto>[],
    this.collections = const <StorytellerCollectionDto>[],
    this.tags = const <String>[],
    this.hasEbook = false,
    this.hasAudiobook = false,
    this.hasReadaloud = false,
    this.readaloudStatus,
    this.statusName,
    this.status,
    this.createdAtEpochMs,
    this.updatedAtEpochMs,
    this.position,
  });

  factory StorytellerBookDto.fromJson(Map<String, dynamic> json) {
    final uuid = jsonNonEmptyString(json['uuid']) ?? '';
    final title = jsonNonEmptyString(json['title']) ?? uuid;

    final authors = _parsePeople(json['authors']);
    final narrators = _parsePeople(json['narrators']);
    final series = _parseSeries(json['series']);
    final collections = _parseCollections(json['collections']);
    final tags = _parseTags(json['tags']);

    final ebookNode = json['ebook'];
    final audiobookNode = json['audiobook'];
    final readaloudNode = json['readaloud'];
    final hasEbook = ebookNode != null;
    final hasAudiobook = audiobookNode != null;
    final hasReadaloud = readaloudNode != null;
    final readaloudStatus = jsonNonEmptyString(jsonMapFromDynamic(readaloudNode)['status']);
    final rawStatus = json['status'];
    StorytellerStatusDto? status;
    if (rawStatus is Map) {
      status = StorytellerStatusDto.fromJson(jsonMapFromDynamic(rawStatus));
    }
    final statusName = status?.name;

    final rawPosition = json['position'];
    StorytellerPositionDto? position;
    if (rawPosition is Map) {
      position = StorytellerPositionDto.fromJson(jsonMapFromDynamic(rawPosition));
    }

    return StorytellerBookDto(
      uuid: uuid,
      title: title,
      subtitle: jsonNonEmptyString(json['subtitle']),
      description: jsonNonEmptyString(json['description']),
      language: jsonNonEmptyString(json['language']),
      publicationDate: jsonNonEmptyString(json['publicationDate']),
      durationSeconds: jsonDoubleFromDynamic(json['duration']),
      authors: authors,
      narrators: narrators,
      series: series,
      collections: collections,
      tags: tags,
      hasEbook: hasEbook,
      hasAudiobook: hasAudiobook,
      hasReadaloud: hasReadaloud,
      readaloudStatus: readaloudStatus,
      statusName: statusName,
      status: status,
      createdAtEpochMs: storytellerParseEpochMs(json['createdAt']),
      updatedAtEpochMs: storytellerParseEpochMs(json['updatedAt']),
      position: position,
    );
  }

  final String uuid;
  final String title;
  final String? subtitle;
  final String? description;
  final String? language;
  final String? publisher;
  final String? publicationDate;
  final double? durationSeconds;
  final List<StorytellerPersonDto> authors;
  final List<StorytellerPersonDto> narrators;
  final List<StorytellerSeriesDto> series;
  final List<StorytellerCollectionDto> collections;
  final List<String> tags;
  final bool hasEbook;
  final bool hasAudiobook;
  final bool hasReadaloud;
  final String? readaloudStatus;
  final String? statusName;
  final StorytellerStatusDto? status;
  final int? createdAtEpochMs;
  final int? updatedAtEpochMs;
  final StorytellerPositionDto? position;

  bool get isReadaloudReady => hasReadaloud && readaloudStatus == 'ALIGNED';

  static List<StorytellerPersonDto> _parsePeople(Object? raw) {
    if (raw is! List) {
      return const <StorytellerPersonDto>[];
    }

    return raw.map(StorytellerPersonDto.fromDynamic).where((person) => person.name.isNotEmpty).toList(growable: false);
  }

  static List<StorytellerSeriesDto> _parseSeries(Object? raw) {
    if (raw is! List) {
      return const <StorytellerSeriesDto>[];
    }
    return raw.map(StorytellerSeriesDto.fromDynamic).where((entry) => entry.name.isNotEmpty).toList(growable: false);
  }

  static List<StorytellerCollectionDto> _parseCollections(Object? raw) {
    if (raw is! List) {
      return const <StorytellerCollectionDto>[];
    }

    final result = <StorytellerCollectionDto>[];
    for (final entry in raw) {
      if (entry is! Map) {
        continue;
      }

      final dto = StorytellerCollectionDto.fromJson(jsonMapFromDynamic(entry));
      if (dto.id.isNotEmpty) {
        result.add(dto);
      }
    }

    return result;
  }

  static List<String> _parseTags(Object? raw) {
    if (raw is! List) {
      return const <String>[];
    }

    final result = <String>[];
    for (final entry in raw) {
      if (entry is Map) {
        final name = jsonNonEmptyString(jsonMapFromDynamic(entry)['name']);
        if (name != null) {
          result.add(name);
        }
      }
    }

    return result;
  }
}
