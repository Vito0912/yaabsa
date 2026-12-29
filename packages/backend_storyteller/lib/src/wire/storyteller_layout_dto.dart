import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_layout_dto.freezed.dart';
part 'storyteller_layout_dto.g.dart';

String _jsonNonEmptyStringOrEmpty(Object? value) => jsonNonEmptyString(value) ?? '';

List<StorytellerSidebarItemDto> _parseSidebarItems(Object? rawItems) {
  if (rawItems is! List) {
    return const <StorytellerSidebarItemDto>[];
  }

  final items = <StorytellerSidebarItemDto>[];
  for (final entry in rawItems) {
    if (entry is! Map) {
      continue;
    }

    items.add(StorytellerSidebarItemDto.fromJson(jsonMapFromDynamic(entry)));
  }

  return List<StorytellerSidebarItemDto>.unmodifiable(items);
}

@freezed
abstract class StorytellerHomeSectionDto with _$StorytellerHomeSectionDto {
  const factory StorytellerHomeSectionDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? uuid,
    @JsonKey(fromJson: jsonNonEmptyString) String? shelfUuid,
    @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) required String kind,
    @JsonKey(fromJson: jsonBoolRequiredFromDynamic) required bool enabled,
    @JsonKey(fromJson: jsonIntRequiredFromDynamic) required int position,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? description,
    @JsonKey(fromJson: jsonNonEmptyString) String? createdAt,
    @JsonKey(fromJson: jsonNonEmptyString) String? updatedAt,
  }) = _StorytellerHomeSectionDto;

  factory StorytellerHomeSectionDto.fromJson(Map<String, dynamic> json) => _$StorytellerHomeSectionDtoFromJson(json);
}

@freezed
abstract class StorytellerSidebarItemDto with _$StorytellerSidebarItemDto {
  const factory StorytellerSidebarItemDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? uuid,
    @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) required String kind,
    @JsonKey(fromJson: jsonNonEmptyString) String? builtinKey,
    @JsonKey(fromJson: jsonNonEmptyString) String? collectionUuid,
    @JsonKey(fromJson: jsonNonEmptyString) String? shelfUuid,
    @JsonKey(fromJson: jsonIntRequiredFromDynamic) required int position,
    @JsonKey(fromJson: jsonBoolRequiredFromDynamic) required bool hidden,
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? icon,
    @JsonKey(fromJson: jsonNonEmptyString) String? color,
  }) = _StorytellerSidebarItemDto;

  factory StorytellerSidebarItemDto.fromJson(Map<String, dynamic> json) => _$StorytellerSidebarItemDtoFromJson(json);
}

@freezed
abstract class StorytellerSidebarSectionDto with _$StorytellerSidebarSectionDto {
  const factory StorytellerSidebarSectionDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? uuid,
    @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) required String name,
    @JsonKey(fromJson: _jsonNonEmptyStringOrEmpty) required String kind,
    @JsonKey(fromJson: jsonIntRequiredFromDynamic) required int position,
    @JsonKey(fromJson: jsonBoolRequiredFromDynamic) required bool hidden,
    @JsonKey(fromJson: _parseSidebarItems)
    @Default(<StorytellerSidebarItemDto>[])
    List<StorytellerSidebarItemDto> items,
  }) = _StorytellerSidebarSectionDto;

  factory StorytellerSidebarSectionDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerSidebarSectionDtoFromJson(json);
}
