import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_rendition_dto.freezed.dart';
part 'audiosilo_rendition_dto.g.dart';

@freezed
abstract class AudioSiloRenditionStatusDto with _$AudioSiloRenditionStatusDto {
  const factory AudioSiloRenditionStatusDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? kind,
    @Default(<AudioSiloRenditionFileDto>[]) List<AudioSiloRenditionFileDto> files,
  }) = _AudioSiloRenditionStatusDto;

  factory AudioSiloRenditionStatusDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloRenditionStatusDtoFromJson(json);
}

@freezed
abstract class AudioSiloRenditionFileDto with _$AudioSiloRenditionFileDto {
  const factory AudioSiloRenditionFileDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(fromJson: jsonNonEmptyString) String? state,
    @JsonKey(fromJson: jsonIntFromDynamic) int? bytes,
    @JsonKey(name: 'retry_after_seconds', fromJson: jsonIntFromDynamic) int? retryAfterSeconds,
  }) = _AudioSiloRenditionFileDto;

  factory AudioSiloRenditionFileDto.fromJson(Map<String, dynamic> json) => _$AudioSiloRenditionFileDtoFromJson(json);
}
