import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_rating_dto.freezed.dart';
part 'storyteller_rating_dto.g.dart';

@freezed
abstract class StorytellerRatingDto with _$StorytellerRatingDto {
  const factory StorytellerRatingDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? bookUuid,
    @JsonKey(fromJson: jsonDoubleFromDynamic) double? rating,
    Map<String, double>? dimensions,
    @JsonKey(fromJson: jsonNonEmptyString) String? review,
    @JsonKey(fromJson: jsonNonEmptyString) String? updatedAt,
    @JsonKey(fromJson: jsonNonEmptyString) String? createdAt,
  }) = _StorytellerRatingDto;

  factory StorytellerRatingDto.fromJson(Map<String, dynamic> json) => _$StorytellerRatingDtoFromJson(json);
}

@freezed
abstract class StorytellerAxisDto with _$StorytellerAxisDto {
  const factory StorytellerAxisDto({required String id, required String label}) = _StorytellerAxisDto;

  factory StorytellerAxisDto.fromJson(Map<String, dynamic> json) => _$StorytellerAxisDtoFromJson(json);
}

@freezed
abstract class StorytellerRatingPreferencesDto with _$StorytellerRatingPreferencesDto {
  const factory StorytellerRatingPreferencesDto({List<StorytellerAxisDto>? ratingDimensions}) =
      _StorytellerRatingPreferencesDto;

  factory StorytellerRatingPreferencesDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerRatingPreferencesDtoFromJson(json);
}
