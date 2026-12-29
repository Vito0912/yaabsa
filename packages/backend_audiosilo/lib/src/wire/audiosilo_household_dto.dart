import 'package:backend_audiosilo/src/wire/audiosilo_account_dto.dart';
import 'package:backend_audiosilo/src/wire/audiosilo_auth_dto.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_household_dto.freezed.dart';
part 'audiosilo_household_dto.g.dart';

@freezed
abstract class AudioSiloHouseSettingsDto with _$AudioSiloHouseSettingsDto {
  const factory AudioSiloHouseSettingsDto({
    @JsonKey(name: 'share_listening', fromJson: jsonBoolFromDynamic) bool? shareListening,
  }) = _AudioSiloHouseSettingsDto;

  factory AudioSiloHouseSettingsDto.fromJson(Map<String, dynamic> json) => _$AudioSiloHouseSettingsDtoFromJson(json);
}

@freezed
abstract class AudioSiloListeningDto with _$AudioSiloListeningDto {
  const factory AudioSiloListeningDto({
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? sharing,
    @Default(<AudioSiloListenerDto>[]) List<AudioSiloListenerDto> listening,
  }) = _AudioSiloListeningDto;

  factory AudioSiloListeningDto.fromJson(Map<String, dynamic> json) => _$AudioSiloListeningDtoFromJson(json);
}

@freezed
abstract class AudioSiloListenerDto with _$AudioSiloListenerDto {
  const factory AudioSiloListenerDto({
    @JsonKey(name: 'outside_grant', fromJson: jsonBoolFromDynamic) bool? outsideGrant,
    @JsonKey(name: 'user_id', fromJson: jsonStringFromDynamic) String? userId,
    @JsonKey(fromJson: jsonNonEmptyString) String? username,
    @JsonKey(name: 'library_id', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(fromJson: jsonNonEmptyString) String? path,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? author,
    @JsonKey(fromJson: jsonNonEmptyString) String? state,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? position,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,
    @JsonKey(fromJson: jsonNonEmptyString) String? chapter,
    @JsonKey(name: 'chapter_index', fromJson: jsonIntFromDynamic) int? chapterIndex,
    @JsonKey(name: 'updated_at', fromJson: jsonNonEmptyString) String? updatedAt,
    @JsonKey(name: 'cover_version', fromJson: jsonNonEmptyString) String? coverVersion,
  }) = _AudioSiloListenerDto;

  factory AudioSiloListenerDto.fromJson(Map<String, dynamic> json) => _$AudioSiloListenerDtoFromJson(json);
}

@freezed
abstract class AudioSiloMembersDto with _$AudioSiloMembersDto {
  const factory AudioSiloMembersDto({
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? allowed,
    @JsonKey(fromJson: jsonNonEmptyString) String? reason,
    @JsonKey(fromJson: jsonIntFromDynamic) int? max,
    @Default(<AudioSiloMemberDto>[]) List<AudioSiloMemberDto> members,
  }) = _AudioSiloMembersDto;

  factory AudioSiloMembersDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMembersDtoFromJson(json);
}

@freezed
abstract class AudioSiloCreatedMemberDto with _$AudioSiloCreatedMemberDto {
  const factory AudioSiloCreatedMemberDto({required AudioSiloMemberDto member}) = _AudioSiloCreatedMemberDto;

  factory AudioSiloCreatedMemberDto.fromJson(Map<String, dynamic> json) => _$AudioSiloCreatedMemberDtoFromJson(json);
}

@freezed
abstract class AudioSiloMemberDto with _$AudioSiloMemberDto {
  const factory AudioSiloMemberDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? username,
    @JsonKey(fromJson: jsonNonEmptyString) String? kind,
    @JsonKey(fromJson: jsonNonEmptyString) String? access,
    @JsonKey(fromJson: jsonIntFromDynamic) int? devices,
    @Default(<AudioSiloMemberCollectionDto>[]) List<AudioSiloMemberCollectionDto> collections,
    @JsonKey(name: 'last_listened_at', fromJson: jsonNonEmptyString) String? lastListenedAt,
  }) = _AudioSiloMemberDto;

  factory AudioSiloMemberDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMemberDtoFromJson(json);
}

@freezed
abstract class AudioSiloMemberCollectionDto with _$AudioSiloMemberCollectionDto {
  const factory AudioSiloMemberCollectionDto({
    @JsonKey(fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonIntFromDynamic) int? items,
  }) = _AudioSiloMemberCollectionDto;

  factory AudioSiloMemberCollectionDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloMemberCollectionDtoFromJson(json);
}

@freezed
abstract class AudioSiloMemberSessionDto with _$AudioSiloMemberSessionDto {
  const factory AudioSiloMemberSessionDto({
    @JsonKey(name: 'token', fromJson: jsonStringFromDynamic) String? token,
    @JsonKey(name: 'user') AudioSiloUserDto? user,
    @JsonKey(name: 'server_id', fromJson: jsonStringFromDynamic) String? serverId,
    @JsonKey(name: 'addresses') AudioSiloAddressesDto? addresses,
  }) = _AudioSiloMemberSessionDto;

  factory AudioSiloMemberSessionDto.fromJson(Map<String, dynamic> json) => _$AudioSiloMemberSessionDtoFromJson(json);
}
