import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'abs_library_dto.freezed.dart';
part 'abs_library_dto.g.dart';

@freezed
abstract class AbsLibraryStatsDto with _$AbsLibraryStatsDto {
  const factory AbsLibraryStatsDto({@JsonKey(name: 'totalItems', fromJson: jsonIntFromDynamic) int? totalItems}) =
      _AbsLibraryStatsDto;

  factory AbsLibraryStatsDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryStatsDtoFromJson(json);
}

@freezed
abstract class AbsLibraryDto with _$AbsLibraryDto {
  const factory AbsLibraryDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'name', fromJson: jsonStringFromDynamic) String? name,
    @JsonKey(name: 'displayOrder', fromJson: jsonIntRequiredFromDynamic) @Default(0) int displayOrder,
    @JsonKey(name: 'icon', fromJson: jsonStringFromDynamic) String? icon,
    @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,
    @JsonKey(name: 'provider', fromJson: jsonStringFromDynamic) String? provider,
    @JsonKey(name: 'settings') Map<String, dynamic>? settings,
    @JsonKey(name: 'folders') List<Map<String, dynamic>>? folders,
    @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,
    @JsonKey(name: 'lastUpdate', fromJson: jsonIntFromDynamic) int? lastUpdate,
    @JsonKey(name: 'stats') AbsLibraryStatsDto? stats,
  }) = _AbsLibraryDto;

  factory AbsLibraryDto.fromJson(Map<String, dynamic> json) => _$AbsLibraryDtoFromJson(json);
}

@freezed
abstract class AbsLibrariesResponseDto with _$AbsLibrariesResponseDto {
  const factory AbsLibrariesResponseDto({
    @JsonKey(name: 'libraries') @Default(<AbsLibraryDto>[]) List<AbsLibraryDto> libraries,
  }) = _AbsLibrariesResponseDto;

  factory AbsLibrariesResponseDto.fromJson(Map<String, dynamic> json) => _$AbsLibrariesResponseDtoFromJson(json);
}
