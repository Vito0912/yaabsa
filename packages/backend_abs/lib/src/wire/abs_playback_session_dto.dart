import 'package:backend_abs/src/wire/abs_media_item_dto.dart';
import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'abs_playback_session_dto.freezed.dart';
part 'abs_playback_session_dto.g.dart';

@freezed
abstract class AbsPlaybackSessionDto with _$AbsPlaybackSessionDto {
  const factory AbsPlaybackSessionDto({
    @JsonKey(name: 'id', fromJson: jsonStringFromDynamic) String? id,
    @JsonKey(name: 'libraryId', fromJson: jsonStringFromDynamic) String? libraryId,
    @JsonKey(name: 'libraryItemId', fromJson: jsonStringFromDynamic) String? libraryItemId,
    @JsonKey(name: 'episodeId', fromJson: jsonStringFromDynamic) String? episodeId,
    @JsonKey(name: 'mediaType', fromJson: jsonStringFromDynamic) String? mediaType,
    @JsonKey(name: 'displayTitle', fromJson: jsonStringFromDynamic) String? displayTitle,
    @JsonKey(name: 'displayAuthor', fromJson: jsonStringFromDynamic) String? displayAuthor,
    @JsonKey(name: 'duration', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double duration,
    @JsonKey(name: 'currentTime', fromJson: jsonDoubleRequiredFromDynamic) @Default(0) double currentTime,
    @JsonKey(name: 'playMethod', fromJson: jsonIntFromDynamic) int? playMethod,
    @JsonKey(name: 'audioTracks') @Default(<AbsAudioTrackDto>[]) List<AbsAudioTrackDto> audioTracks,
    @JsonKey(name: 'chapters') @Default(<AbsChapterDto>[]) List<AbsChapterDto> chapters,
  }) = _AbsPlaybackSessionDto;

  factory AbsPlaybackSessionDto.fromJson(Map<String, dynamic> json) => _$AbsPlaybackSessionDtoFromJson(json);
}
