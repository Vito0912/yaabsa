import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'abs_bookmark_dto.freezed.dart';
part 'abs_bookmark_dto.g.dart';

@freezed
abstract class AbsBookmarkDto with _$AbsBookmarkDto {
  const factory AbsBookmarkDto({
    @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,
    @JsonKey(name: 'title', fromJson: jsonStringFromDynamic) String? title,
    @JsonKey(name: 'time', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double time,
    @JsonKey(name: 'createdAt', fromJson: jsonIntFromDynamic) int? createdAt,
  }) = _AbsBookmarkDto;

  factory AbsBookmarkDto.fromJson(Map<String, dynamic> json) => _$AbsBookmarkDtoFromJson(json);
}

@freezed
abstract class AbsBookmarksResponseDto with _$AbsBookmarksResponseDto {
  const factory AbsBookmarksResponseDto({
    @JsonKey(name: 'bookmarks') @Default(<AbsBookmarkDto>[]) List<AbsBookmarkDto> bookmarks,
  }) = _AbsBookmarksResponseDto;

  factory AbsBookmarksResponseDto.fromJson(Map<String, dynamic> json) => _$AbsBookmarksResponseDtoFromJson(json);
}
