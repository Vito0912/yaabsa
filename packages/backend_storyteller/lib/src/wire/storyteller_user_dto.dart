import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_user_dto.freezed.dart';
part 'storyteller_user_dto.g.dart';

Map<String, bool> _parsePermissions(Object? rawPermissions) {
  if (rawPermissions is! Map) {
    return const <String, bool>{};
  }

  final permissions = <String, bool>{};
  for (final entry in rawPermissions.entries) {
    final key = entry.key;
    final value = entry.value;
    if (key is String && value is bool) {
      permissions[key] = value;
    }
  }

  return Map<String, bool>.unmodifiable(permissions);
}

@freezed
abstract class StorytellerServerUserDto with _$StorytellerServerUserDto {
  const factory StorytellerServerUserDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? username,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? email,
    @JsonKey(fromJson: _parsePermissions) @Default(<String, bool>{}) Map<String, bool> permissions,
  }) = _StorytellerServerUserDto;

  factory StorytellerServerUserDto.fromJson(Map<String, dynamic> json) => _$StorytellerServerUserDtoFromJson(json);
}
