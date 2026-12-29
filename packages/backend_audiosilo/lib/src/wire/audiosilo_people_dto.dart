import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_people_dto.freezed.dart';
part 'audiosilo_people_dto.g.dart';

@freezed
abstract class AudioSiloPortraitVariantsDto with _$AudioSiloPortraitVariantsDto {
  const factory AudioSiloPortraitVariantsDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? flat,
    @JsonKey(fromJson: jsonNonEmptyString) String? painted,
    @JsonKey(fromJson: jsonNonEmptyString) String? engraved,
  }) = _AudioSiloPortraitVariantsDto;

  factory AudioSiloPortraitVariantsDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloPortraitVariantsDtoFromJson(json);
}

@freezed
abstract class AudioSiloPersonPortraitDto with _$AudioSiloPersonPortraitDto {
  const factory AudioSiloPersonPortraitDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? role,
    @JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) String? personId,
    AudioSiloPortraitVariantsDto? portraits,
  }) = _AudioSiloPersonPortraitDto;

  factory AudioSiloPersonPortraitDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPersonPortraitDtoFromJson(json);
}

@freezed
abstract class AudioSiloPeoplePortraitsResponseDto with _$AudioSiloPeoplePortraitsResponseDto {
  const factory AudioSiloPeoplePortraitsResponseDto({
    @Default(<AudioSiloPersonPortraitDto>[]) List<AudioSiloPersonPortraitDto> people,
  }) = _AudioSiloPeoplePortraitsResponseDto;

  factory AudioSiloPeoplePortraitsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloPeoplePortraitsResponseDtoFromJson(json);
}

@freezed
abstract class AudioSiloPersonProfileDto with _$AudioSiloPersonProfileDto {
  const factory AudioSiloPersonProfileDto({
    @JsonKey(name: 'person_id', fromJson: jsonNonEmptyString) String? personId,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? role,
    @JsonKey(fromJson: jsonNonEmptyString) String? description,
    AudioSiloPortraitVariantsDto? portraits,
  }) = _AudioSiloPersonProfileDto;

  factory AudioSiloPersonProfileDto.fromJson(Map<String, dynamic> json) => _$AudioSiloPersonProfileDtoFromJson(json);
}
