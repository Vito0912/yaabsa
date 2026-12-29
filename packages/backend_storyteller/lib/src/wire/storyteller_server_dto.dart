import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_server_dto.freezed.dart';
part 'storyteller_server_dto.g.dart';

@freezed
abstract class StorytellerPublicServerDto with _$StorytellerPublicServerDto {
  const factory StorytellerPublicServerDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? id,
    @JsonKey(fromJson: jsonNonEmptyString) String? publicKey,
    @JsonKey(fromJson: jsonNonEmptyString) String? publicUrl,
    @JsonKey(fromJson: jsonStringListFromDynamic) @Default(<String>[]) List<String> capabilities,
  }) = _StorytellerPublicServerDto;

  factory StorytellerPublicServerDto.fromJson(Map<String, dynamic> json) => _$StorytellerPublicServerDtoFromJson(json);
}

@freezed
abstract class StorytellerServerDetailsDto with _$StorytellerServerDetailsDto {
  const factory StorytellerServerDetailsDto({@JsonKey(fromJson: jsonNonEmptyString) String? version}) =
      _StorytellerServerDetailsDto;

  factory StorytellerServerDetailsDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerServerDetailsDtoFromJson(json);
}
