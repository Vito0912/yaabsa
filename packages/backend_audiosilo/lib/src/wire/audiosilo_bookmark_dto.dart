import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_bookmark_dto.freezed.dart';
part 'audiosilo_bookmark_dto.g.dart';

@freezed
abstract class AudioSiloBookmarkDto with _$AudioSiloBookmarkDto {
  const factory AudioSiloBookmarkDto({
    @JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) required int id,
    @JsonKey(name: 'library_id', fromJson: jsonIntRequiredFromDynamic) required int libraryId,
    @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,
    @JsonKey(name: 'position', fromJson: jsonDoubleRequiredFromDynamic) required double position,
    @JsonKey(name: 'note', fromJson: jsonStringFromDynamic) String? note,
    @JsonKey(name: 'label', fromJson: jsonStringFromDynamic) String? label,
    @JsonKey(name: 'client_id', fromJson: jsonStringFromDynamic) String? clientId,
    @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) String? createdAt,
  }) = _AudioSiloBookmarkDto;

  factory AudioSiloBookmarkDto.fromJson(Map<String, dynamic> json) => _$AudioSiloBookmarkDtoFromJson(json);
}

@freezed
abstract class AudioSiloBookmarksResponseDto with _$AudioSiloBookmarksResponseDto {
  const factory AudioSiloBookmarksResponseDto({
    @JsonKey(name: 'bookmarks') @Default(<AudioSiloBookmarkDto>[]) List<AudioSiloBookmarkDto> bookmarks,
    @JsonKey(name: 'next_cursor', fromJson: jsonStringFromDynamic) String? nextCursor,
  }) = _AudioSiloBookmarksResponseDto;

  factory AudioSiloBookmarksResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloBookmarksResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloNoteDto with _$AudioSiloNoteDto {
  const factory AudioSiloNoteDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? position,
    @JsonKey(fromJson: jsonStringFromDynamic) String? body,
    @JsonKey(name: 'created_at', fromJson: jsonNonEmptyString) String? createdAt,
  }) = _AudioSiloNoteDto;

  factory AudioSiloNoteDto.fromJson(Map<String, dynamic> json) => _$AudioSiloNoteDtoFromJson(json);
}

@freezed
abstract class AudioSiloNotesDto with _$AudioSiloNotesDto {
  const factory AudioSiloNotesDto({
    @Default(<AudioSiloNoteDto>[]) List<AudioSiloNoteDto> notes,
    @JsonKey(name: 'next_cursor', fromJson: jsonNonEmptyString) String? nextCursor,
  }) = _AudioSiloNotesDto;

  factory AudioSiloNotesDto.fromJson(Map<String, dynamic> json) => _$AudioSiloNotesDtoFromJson(json);
}
