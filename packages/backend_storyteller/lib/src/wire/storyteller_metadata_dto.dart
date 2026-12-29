import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_metadata_dto.freezed.dart';
part 'storyteller_metadata_dto.g.dart';

@freezed
abstract class StorytellerBookTagDto with _$StorytellerBookTagDto {
  const factory StorytellerBookTagDto({required String name}) = _StorytellerBookTagDto;

  factory StorytellerBookTagDto.fromJson(Map<String, dynamic> json) => _$StorytellerBookTagDtoFromJson(json);
}

@freezed
abstract class StorytellerMetadataDto with _$StorytellerMetadataDto {
  const factory StorytellerMetadataDto({
    required String title,
    String? subtitle,
    String? language,
    String? description,
    String? publicationDate,
    String? releaseDate,
    int? pageCount,
    required List<StorytellerBookTagDto> tags,
  }) = _StorytellerMetadataDto;

  factory StorytellerMetadataDto.fromJson(Map<String, dynamic> json) => _$StorytellerMetadataDtoFromJson(json);
}
