import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_status_dto.freezed.dart';
part 'storyteller_status_dto.g.dart';

@freezed
abstract class StorytellerStatusDto with _$StorytellerStatusDto {
  const factory StorytellerStatusDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? uuid,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? label,
    @JsonKey(fromJson: jsonBoolFromDynamic) bool? isDefault,
  }) = _StorytellerStatusDto;

  factory StorytellerStatusDto.fromJson(Map<String, dynamic> json) => _$StorytellerStatusDtoFromJson(json);
}
