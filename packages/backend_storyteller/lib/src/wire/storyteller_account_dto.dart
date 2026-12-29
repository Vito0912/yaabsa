import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_account_dto.freezed.dart';
part 'storyteller_account_dto.g.dart';

@freezed
abstract class StorytellerPermissionsDto with _$StorytellerPermissionsDto {
  const factory StorytellerPermissionsDto({
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? userList,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? settingsUpdate,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? bookDownload,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? bookUpdate,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? bookDelete,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? bookCreate,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? bookProcess,
  }) = _StorytellerPermissionsDto;

  factory StorytellerPermissionsDto.fromJson(Map<String, dynamic> json) => _$StorytellerPermissionsDtoFromJson(json);
}

@freezed
abstract class StorytellerProfileDto with _$StorytellerProfileDto {
  const factory StorytellerProfileDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? username,
    @JsonKey(fromJson: jsonNonEmptyString) String? email,
    StorytellerPermissionsDto? permissions,
  }) = _StorytellerProfileDto;

  factory StorytellerProfileDto.fromJson(Map<String, dynamic> json) => _$StorytellerProfileDtoFromJson(json);
}

@freezed
abstract class StorytellerApiTokenDto with _$StorytellerApiTokenDto {
  const factory StorytellerApiTokenDto({@JsonKey(fromJson: jsonNonEmptyString) String? token}) =
      _StorytellerApiTokenDto;

  factory StorytellerApiTokenDto.fromJson(Map<String, dynamic> json) => _$StorytellerApiTokenDtoFromJson(json);
}

@freezed
abstract class StorytellerInviteDto with _$StorytellerInviteDto {
  const factory StorytellerInviteDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? key,
    @JsonKey(fromJson: jsonNonEmptyString) String? email,
  }) = _StorytellerInviteDto;

  factory StorytellerInviteDto.fromJson(Map<String, dynamic> json) => _$StorytellerInviteDtoFromJson(json);
}
