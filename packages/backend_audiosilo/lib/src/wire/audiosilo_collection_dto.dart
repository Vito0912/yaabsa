import 'package:backend_audiosilo/src/wire/audiosilo_book_dto.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_collection_dto.freezed.dart';
part 'audiosilo_collection_dto.g.dart';

@freezed
abstract class AudioSiloCollectionDto with _$AudioSiloCollectionDto {
  const factory AudioSiloCollectionDto({
    @JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) required int id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'owned', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool owned,
    @JsonKey(name: 'item_count', fromJson: jsonIntRequiredFromDynamic) @Default(0) int itemCount,
    @JsonKey(name: 'preview') @Default(<AudioSiloBookDto>[]) List<AudioSiloBookDto> preview,
    @JsonKey(name: 'owner') AudioSiloShareUserDto? owner,
    @JsonKey(name: 'shared_with') @Default(<AudioSiloShareUserDto>[]) List<AudioSiloShareUserDto> sharedWith,
    @JsonKey(name: 'created_at', fromJson: jsonStringFromDynamic) String? createdAt,
    @JsonKey(name: 'updated_at', fromJson: jsonStringFromDynamic) String? updatedAt,
  }) = _AudioSiloCollectionDto;

  factory AudioSiloCollectionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCollectionDtoFromJson(json);
}

@freezed
abstract class AudioSiloCollectionsResponseDto with _$AudioSiloCollectionsResponseDto {
  const factory AudioSiloCollectionsResponseDto({
    @JsonKey(name: 'collections') @Default(<AudioSiloCollectionDto>[]) List<AudioSiloCollectionDto> collections,
  }) = _AudioSiloCollectionsResponseDto;

  factory AudioSiloCollectionsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloCollectionsResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloCollectionDetailDto with _$AudioSiloCollectionDetailDto {
  const factory AudioSiloCollectionDetailDto({
    required AudioSiloCollectionDto collection,
    @Default(<AudioSiloCollectionEntryDto>[]) List<AudioSiloCollectionEntryDto> items,
  }) = _AudioSiloCollectionDetailDto;

  factory AudioSiloCollectionDetailDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloCollectionDetailDtoFromJson(json);
}

@freezed
abstract class AudioSiloCollectionEntryDto with _$AudioSiloCollectionEntryDto {
  const factory AudioSiloCollectionEntryDto({
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    String? path,
    AudioSiloBookDto? book,
  }) = _AudioSiloCollectionEntryDto;

  factory AudioSiloCollectionEntryDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloCollectionEntryDtoFromJson(json);
}

@freezed
abstract class AudioSiloShareUserDto with _$AudioSiloShareUserDto {
  const factory AudioSiloShareUserDto({
    @JsonKey(name: 'id', fromJson: jsonIntRequiredFromDynamic) required int id,
    @JsonKey(name: 'username', fromJson: jsonStringFromDynamic) String? username,
  }) = _AudioSiloShareUserDto;

  factory AudioSiloShareUserDto.fromJson(Map<String, dynamic> json) => _$AudioSiloShareUserDtoFromJson(json);
}

@freezed
abstract class AudioSiloShareTargetsResponseDto with _$AudioSiloShareTargetsResponseDto {
  const factory AudioSiloShareTargetsResponseDto({
    @JsonKey(name: 'users') @Default(<AudioSiloShareUserDto>[]) List<AudioSiloShareUserDto> users,
  }) = _AudioSiloShareTargetsResponseDto;

  factory AudioSiloShareTargetsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloShareTargetsResponseDtoFromJson(json);
}
