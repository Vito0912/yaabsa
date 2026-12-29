import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_shelf_dto.freezed.dart';
part 'storyteller_shelf_dto.g.dart';

@freezed
abstract class StorytellerShelfRuleDto with _$StorytellerShelfRuleDto {
  const factory StorytellerShelfRuleDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? type,
    @Default(<StorytellerShelfRuleDto>[]) List<StorytellerShelfRuleDto> children,
    @JsonKey(fromJson: jsonNonEmptyString) String? field,
    @JsonKey(fromJson: jsonNonEmptyString) String? operator,
    Object? value,
    StorytellerShelfRuleDto? child,
    String? qualifier,
    String? format,
  }) = _StorytellerShelfRuleDto;

  factory StorytellerShelfRuleDto.fromJson(Map<String, dynamic> json) => _$StorytellerShelfRuleDtoFromJson(json);
}

@freezed
abstract class StorytellerShelfDto with _$StorytellerShelfDto {
  const factory StorytellerShelfDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? uuid,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? description,
    StorytellerShelfRuleDto? filter,
    @Default(<StorytellerShelfBookDto>[]) List<StorytellerShelfBookDto> books,
    @JsonKey(fromJson: jsonNonEmptyString) String? orderBy,
    @JsonKey(fromJson: jsonNonEmptyString) String? orderDirection,
    @JsonKey(fromJson: jsonIntFromDynamic) int? limitCount,
    @JsonKey(fromJson: jsonNonEmptyString) String? icon,
    @JsonKey(fromJson: jsonNonEmptyString) String? color,
  }) = _StorytellerShelfDto;

  factory StorytellerShelfDto.fromJson(Map<String, dynamic> json) => _$StorytellerShelfDtoFromJson(json);
}

@freezed
abstract class StorytellerFacetDto with _$StorytellerFacetDto {
  const factory StorytellerFacetDto({required String key, required String name, required int bookCount}) =
      _StorytellerFacetDto;

  factory StorytellerFacetDto.fromJson(Map<String, dynamic> json) => _$StorytellerFacetDtoFromJson(json);
}

@freezed
abstract class StorytellerShelfBookDto with _$StorytellerShelfBookDto {
  const factory StorytellerShelfBookDto({required String bookUuid}) = _StorytellerShelfBookDto;

  factory StorytellerShelfBookDto.fromJson(Map<String, dynamic> json) => _$StorytellerShelfBookDtoFromJson(json);
}

@freezed
abstract class StorytellerHomeSectionDto with _$StorytellerHomeSectionDto {
  const factory StorytellerHomeSectionDto({
    required String kind,
    required bool enabled,
    String? shelfUuid,
    String? name,
  }) = _StorytellerHomeSectionDto;

  factory StorytellerHomeSectionDto.fromJson(Map<String, dynamic> json) => _$StorytellerHomeSectionDtoFromJson(json);
}

@freezed
abstract class StorytellerCountDto with _$StorytellerCountDto {
  const factory StorytellerCountDto({required int count}) = _StorytellerCountDto;

  factory StorytellerCountDto.fromJson(Map<String, dynamic> json) => _$StorytellerCountDtoFromJson(json);
}
