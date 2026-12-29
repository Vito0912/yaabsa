import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_ereader_delivery_dto.freezed.dart';
part 'storyteller_ereader_delivery_dto.g.dart';

@freezed
abstract class StorytellerAddressDto with _$StorytellerAddressDto {
  const factory StorytellerAddressDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonNonEmptyString) String? email,
    @JsonKey(name: 'default', fromJson: jsonBoolFromDynamic) bool? isDefault,
  }) = _StorytellerAddressDto;

  factory StorytellerAddressDto.fromJson(Map<String, dynamic> json) => _$StorytellerAddressDtoFromJson(json);
}

@freezed
abstract class StorytellerPreferencesDto with _$StorytellerPreferencesDto {
  const factory StorytellerPreferencesDto({
    @Default(<StorytellerAddressDto>[]) List<StorytellerAddressDto> kindleAddresses,
  }) = _StorytellerPreferencesDto;

  factory StorytellerPreferencesDto.fromJson(Map<String, dynamic> json) => _$StorytellerPreferencesDtoFromJson(json);
}

@freezed
abstract class StorytellerDeliveryDto with _$StorytellerDeliveryDto {
  const factory StorytellerDeliveryDto({
    @JsonKey(fromJson: jsonIntFromDynamic) int? sent,
    @JsonKey(fromJson: jsonIntFromDynamic) int? skipped,
  }) = _StorytellerDeliveryDto;

  factory StorytellerDeliveryDto.fromJson(Map<String, dynamic> json) => _$StorytellerDeliveryDtoFromJson(json);
}
