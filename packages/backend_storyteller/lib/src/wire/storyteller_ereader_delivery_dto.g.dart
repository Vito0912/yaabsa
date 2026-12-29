// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storyteller_ereader_delivery_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StorytellerAddressDto _$StorytellerAddressDtoFromJson(Map<String, dynamic> json) => _StorytellerAddressDto(
  name: jsonNonEmptyString(json['name']),
  email: jsonNonEmptyString(json['email']),
  isDefault: jsonBoolFromDynamic(json['default']),
);

Map<String, dynamic> _$StorytellerAddressDtoToJson(_StorytellerAddressDto instance) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'default': instance.isDefault,
};

_StorytellerPreferencesDto _$StorytellerPreferencesDtoFromJson(Map<String, dynamic> json) => _StorytellerPreferencesDto(
  kindleAddresses:
      (json['kindleAddresses'] as List<dynamic>?)
          ?.map((e) => StorytellerAddressDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StorytellerAddressDto>[],
);

Map<String, dynamic> _$StorytellerPreferencesDtoToJson(_StorytellerPreferencesDto instance) => <String, dynamic>{
  'kindleAddresses': instance.kindleAddresses,
};

_StorytellerDeliveryDto _$StorytellerDeliveryDtoFromJson(Map<String, dynamic> json) =>
    _StorytellerDeliveryDto(sent: jsonIntFromDynamic(json['sent']), skipped: jsonIntFromDynamic(json['skipped']));

Map<String, dynamic> _$StorytellerDeliveryDtoToJson(_StorytellerDeliveryDto instance) => <String, dynamic>{
  'sent': instance.sent,
  'skipped': instance.skipped,
};
