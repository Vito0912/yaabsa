// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_rating_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerRatingDto _$StorytellerRatingDtoFromJson(Map<String, dynamic> json) => _StorytellerRatingDto(
  bookUuid: jsonNonEmptyString(json['bookUuid']),
  rating: jsonDoubleFromDynamic(json['rating']),
  dimensions: (json['dimensions'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, (e as num).toDouble())),
  review: jsonNonEmptyString(json['review']),
  updatedAt: jsonNonEmptyString(json['updatedAt']),
  createdAt: jsonNonEmptyString(json['createdAt']),
);

Map<String, dynamic> _$StorytellerRatingDtoToJson(_StorytellerRatingDto instance) => <String, dynamic>{
  'bookUuid': instance.bookUuid,
  'rating': instance.rating,
  'dimensions': instance.dimensions,
  'review': instance.review,
  'updatedAt': instance.updatedAt,
  'createdAt': instance.createdAt,
};

_StorytellerAxisDto _$StorytellerAxisDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerAxisDto(id: json['id'] as String, label: json['label'] as String);

Map<String, dynamic> _$StorytellerAxisDtoToJson(_StorytellerAxisDto instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
};

_StorytellerRatingPreferencesDto _$StorytellerRatingPreferencesDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerRatingPreferencesDto(
      ratingDimensions: (json['ratingDimensions'] as List<dynamic>?)
          ?.map((e) => StorytellerAxisDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StorytellerRatingPreferencesDtoToJson(_StorytellerRatingPreferencesDto instance) =>
    <String, dynamic>{'ratingDimensions': instance.ratingDimensions};
