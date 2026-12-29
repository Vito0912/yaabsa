import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_ebook_dto.freezed.dart';
part 'storyteller_ebook_dto.g.dart';

@freezed
abstract class StorytellerProgressDto with _$StorytellerProgressDto {
  const factory StorytellerProgressDto({
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? progression,
    @JsonKey(fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> references,
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? modified,
  }) = _StorytellerProgressDto;

  factory StorytellerProgressDto.fromJson(Map<String, dynamic> json) => _$StorytellerProgressDtoFromJson(json);
}
