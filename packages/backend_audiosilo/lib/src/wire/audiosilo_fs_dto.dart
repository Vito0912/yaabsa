import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_fs_dto.freezed.dart';
part 'audiosilo_fs_dto.g.dart';

@freezed
abstract class AudioSiloFsEntryDto with _$AudioSiloFsEntryDto {
  const factory AudioSiloFsEntryDto({
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,
    @JsonKey(name: 'is_dir', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool isDir,
    @JsonKey(name: 'is_audio', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool isAudio,
    @JsonKey(name: 'size', fromJson: jsonIntFromDynamic) int? size,
    @JsonKey(name: 'is_book', fromJson: jsonBoolRequiredFromDynamic) @Default(false) bool isBook,
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
    @JsonKey(name: 'author', fromJson: jsonStringFromDynamic) String? author,
    @JsonKey(name: 'cover_version', fromJson: jsonStringFromDynamic) String? coverVersion,
  }) = _AudioSiloFsEntryDto;

  factory AudioSiloFsEntryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFsEntryDtoFromJson(json);
}

@freezed
abstract class AudioSiloFsResponseDto with _$AudioSiloFsResponseDto {
  const factory AudioSiloFsResponseDto({
    @JsonKey(name: 'path', fromJson: jsonStringFromDynamic) String? path,
    @JsonKey(name: 'entries') @Default(<AudioSiloFsEntryDto>[]) List<AudioSiloFsEntryDto> entries,
  }) = _AudioSiloFsResponseDto;

  factory AudioSiloFsResponseDto.fromJson(Map<String, dynamic> json) => _$AudioSiloFsResponseDtoFromJson(json);
}
