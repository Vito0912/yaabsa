import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_track.freezed.dart';
part 'media_track.g.dart';

@freezed
abstract class MediaTrack with _$MediaTrack {
  const factory MediaTrack({
    required int index,
    required String title,
    required String streamUri,
    @Default(<String, String>{}) Map<String, String> headers,
    @Default(0) double durationSeconds,
    @Default(0) double startOffsetSeconds,
    String? mimeType,
    int? sizeBytes,
    String? fileId,
    String? codec,
  }) = _MediaTrack;

  factory MediaTrack.fromJson(Map<String, dynamic> json) => _$MediaTrackFromJson(json);
}

@freezed
abstract class MediaChapter with _$MediaChapter {
  const factory MediaChapter({
    required int id,
    required String title,
    required double startSeconds,
    required double endSeconds,
  }) = _MediaChapter;

  factory MediaChapter.fromJson(Map<String, dynamic> json) => _$MediaChapterFromJson(json);
}
