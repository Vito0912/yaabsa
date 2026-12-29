import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audiosilo_library_dto.freezed.dart';
part 'audiosilo_library_dto.g.dart';

@freezed
abstract class AudioSiloLibraryDto with _$AudioSiloLibraryDto {
  const factory AudioSiloLibraryDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'kind', fromJson: jsonStringFromDynamic) String? kind,
    @JsonKey(name: 'default_view', fromJson: jsonStringFromDynamic) String? defaultView,
    @JsonKey(name: 'sort_order', fromJson: jsonIntRequiredFromDynamic) @Default(0) int sortOrder,
  }) = _AudioSiloLibraryDto;

  factory AudioSiloLibraryDto.fromJson(Map<String, dynamic> json) => _$AudioSiloLibraryDtoFromJson(json);
}

@freezed
abstract class AudioSiloLibrariesResponseDto with _$AudioSiloLibrariesResponseDto {
  const factory AudioSiloLibrariesResponseDto({
    @JsonKey(name: 'libraries') @Default(<AudioSiloLibraryDto>[]) List<AudioSiloLibraryDto> libraries,
  }) = _AudioSiloLibrariesResponseDto;

  factory AudioSiloLibrariesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AudioSiloLibrariesResponseDtoFromJson(json);
}
