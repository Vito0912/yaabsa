// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audiosilo_bookmark_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioSiloBookmarkDto _$AudioSiloBookmarkDtoFromJson(Map<String, dynamic> json) => _AudioSiloBookmarkDto(
  id: jsonIntRequiredFromDynamic(json['id']),
  libraryId: jsonIntRequiredFromDynamic(json['library_id']),
  path: jsonStringFromDynamic(json['path']),
  position: jsonDoubleRequiredFromDynamic(json['position']),
  note: jsonStringFromDynamic(json['note']),
  label: jsonStringFromDynamic(json['label']),
  clientId: jsonStringFromDynamic(json['client_id']),
  createdAt: jsonStringFromDynamic(json['created_at']),
);

Map<String, dynamic> _$AudioSiloBookmarkDtoToJson(_AudioSiloBookmarkDto instance) => <String, dynamic>{
  'id': instance.id,
  'library_id': instance.libraryId,
  'path': instance.path,
  'position': instance.position,
  'note': instance.note,
  'label': instance.label,
  'client_id': instance.clientId,
  'created_at': instance.createdAt,
};

_AudioSiloBookmarksResponseDto _$AudioSiloBookmarksResponseDtoFromJson(Map<String, dynamic> json) =>
    _AudioSiloBookmarksResponseDto(
      bookmarks:
          (json['bookmarks'] as List<dynamic>?)
              ?.map((e) => AudioSiloBookmarkDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AudioSiloBookmarkDto>[],
      nextCursor: jsonStringFromDynamic(json['next_cursor']),
    );

Map<String, dynamic> _$AudioSiloBookmarksResponseDtoToJson(_AudioSiloBookmarksResponseDto instance) =>
    <String, dynamic>{'bookmarks': instance.bookmarks, 'next_cursor': instance.nextCursor};

_AudioSiloNoteDto _$AudioSiloNoteDtoFromJson(Map<String, dynamic> json) => _AudioSiloNoteDto(
  id: jsonStringFromDynamic(json['id']),
  libraryId: jsonStringFromDynamic(json['library_id']),
  path: jsonNonEmptyString(json['path']),
  position: jsonDoubleFromDynamic(json['position']),
  body: jsonStringFromDynamic(json['body']),
  createdAt: jsonNonEmptyString(json['created_at']),
);

Map<String, dynamic> _$AudioSiloNoteDtoToJson(_AudioSiloNoteDto instance) => <String, dynamic>{
  'id': instance.id,
  'library_id': instance.libraryId,
  'path': instance.path,
  'position': instance.position,
  'body': instance.body,
  'created_at': instance.createdAt,
};

_AudioSiloNotesDto _$AudioSiloNotesDtoFromJson(Map<String, dynamic> json) => _AudioSiloNotesDto(
  notes:
      (json['notes'] as List<dynamic>?)?.map((e) => AudioSiloNoteDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AudioSiloNoteDto>[],
  nextCursor: jsonNonEmptyString(json['next_cursor']),
);

Map<String, dynamic> _$AudioSiloNotesDtoToJson(_AudioSiloNotesDto instance) => <String, dynamic>{
  'notes': instance.notes,
  'next_cursor': instance.nextCursor,
};
