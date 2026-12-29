import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_book_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_catalog_dto.freezed.dart';
part 'storyteller_catalog_dto.g.dart';

List<StorytellerBookDto> _parseStorytellerBookList(Object? raw) {
  if (raw is! List) {
    return const <StorytellerBookDto>[];
  }

  final books = <StorytellerBookDto>[];
  for (final entry in raw) {
    final map = jsonMapFromDynamic(entry);
    if (map.isNotEmpty) {
      books.add(StorytellerBookDto.fromJson(map));
    }
  }

  return books;
}

@freezed
abstract class StorytellerCreatorDto with _$StorytellerCreatorDto {
  const factory StorytellerCreatorDto({
    @JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) int? bookCount,
  }) = _StorytellerCreatorDto;

  factory StorytellerCreatorDto.fromJson(Map<String, dynamic> json) => _$StorytellerCreatorDtoFromJson(json);
}

@freezed
abstract class StorytellerCreatorDetailDto with _$StorytellerCreatorDetailDto {
  const factory StorytellerCreatorDetailDto({
    @JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'books', fromJson: _parseStorytellerBookList, includeToJson: false)
    @Default(<StorytellerBookDto>[])
    List<StorytellerBookDto> books,
  }) = _StorytellerCreatorDetailDto;

  factory StorytellerCreatorDetailDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerCreatorDetailDtoFromJson(json);
}

@freezed
abstract class StorytellerSeriesBookRefDto with _$StorytellerSeriesBookRefDto {
  const factory StorytellerSeriesBookRefDto({@JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid}) =
      _StorytellerSeriesBookRefDto;

  factory StorytellerSeriesBookRefDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerSeriesBookRefDtoFromJson(json);
}

@freezed
abstract class StorytellerSeriesListItemDto with _$StorytellerSeriesListItemDto {
  const factory StorytellerSeriesListItemDto({
    @JsonKey(name: 'uuid', fromJson: jsonStringFromDynamic) String? uuid,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'description', fromJson: jsonStringFromDynamic) String? description,
    @JsonKey(name: 'bookCount', fromJson: jsonIntFromDynamic) int? bookCount,
    @JsonKey(name: 'books') @Default(<StorytellerSeriesBookRefDto>[]) List<StorytellerSeriesBookRefDto> books,
  }) = _StorytellerSeriesListItemDto;

  factory StorytellerSeriesListItemDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerSeriesListItemDtoFromJson(json);
}
