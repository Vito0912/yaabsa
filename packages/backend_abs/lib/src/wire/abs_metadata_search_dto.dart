import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'abs_metadata_search_dto.freezed.dart';
part 'abs_metadata_search_dto.g.dart';

@freezed
abstract class AbsSearchSeriesDto with _$AbsSearchSeriesDto {
  const factory AbsSearchSeriesDto({required String series, @JsonKey(fromJson: jsonNonEmptyString) String? sequence}) =
      _AbsSearchSeriesDto;
  factory AbsSearchSeriesDto.fromJson(Map<String, dynamic> json) => _$AbsSearchSeriesDtoFromJson(json);
}

@freezed
abstract class AbsMetadataSearchDto with _$AbsMetadataSearchDto {
  const factory AbsMetadataSearchDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? title,
    @JsonKey(fromJson: jsonNonEmptyString) String? subtitle,
    @JsonKey(fromJson: jsonNonEmptyString) String? author,
    @JsonKey(fromJson: jsonNonEmptyString) String? artistName,
    @JsonKey(fromJson: jsonNonEmptyString) String? narrator,
    @JsonKey(fromJson: jsonNonEmptyString) String? publisher,
    @JsonKey(fromJson: jsonNonEmptyString) String? description,
    @JsonKey(fromJson: jsonNonEmptyString) String? publishedYear,
    @JsonKey(fromJson: jsonNonEmptyString) String? cover,
    @JsonKey(fromJson: jsonNonEmptyString) String? language,
    @JsonKey(fromJson: jsonNonEmptyString) String? isbn,
    @JsonKey(fromJson: jsonNonEmptyString) String? asin,

    @JsonKey(fromJson: jsonDoubleFromDynamic) double? duration,
    bool? explicit,
    bool? abridged,
    @Default(<String>[]) List<String> genres,
    @Default(<String>[]) List<String> tags,
    @Default(<AbsSearchSeriesDto>[]) List<AbsSearchSeriesDto> series,
  }) = _AbsMetadataSearchDto;
  factory AbsMetadataSearchDto.fromJson(Map<String, dynamic> json) => _$AbsMetadataSearchDtoFromJson(json);
}
