import 'package:audio_service/audio_service.dart';
import 'package:backend_abs/api/library_items/audio_track.dart';
import 'package:backend_abs/api/library_items/chapter.dart';
import 'package:backend_core/backend_core.dart' hide MediaItem;
import 'package:yaabsa/util/extensions.dart';
import 'package:yaabsa/util/logger.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:just_audio/just_audio.dart'
    show AudioSource, ProgressiveAudioSource, ProgressiveAudioSourceOptions, AndroidExtractorOptions;

part 'internal_media.freezed.dart';
part 'internal_media.g.dart';

const int playerCoverRequestDimension = 2000;
const int notificationArtworkRequestDimension = 1024;
const int notificationArtworkDecodeMaxDimension = 1024;

bool _isRemoteAudiobookshelfCover(Uri coverUri) {
  final scheme = coverUri.scheme.toLowerCase();
  return (scheme == 'http' || scheme == 'https') && RegExp(r'/api/items/[^/]+/cover/?$').hasMatch(coverUri.path);
}

Uri? libraryItemCoverUri(Uri? coverUri) {
  if (coverUri == null || !_isRemoteAudiobookshelfCover(coverUri)) {
    return coverUri;
  }

  final queryParameters = <String, String>{...coverUri.queryParameters}
    ..remove('width')
    ..remove('height');
  return coverUri.replace(queryParameters: queryParameters);
}

Uri? _sizedRemoteCoverUri(Uri? coverUri, int dimension) {
  if (coverUri == null || !_isRemoteAudiobookshelfCover(coverUri)) {
    return coverUri;
  }

  return coverUri.replace(
    queryParameters: <String, String>{...coverUri.queryParameters, 'width': '$dimension', 'height': '$dimension'},
  );
}

Uri? notificationArtworkUri(Uri? coverUri) {
  return _sizedRemoteCoverUri(coverUri, notificationArtworkRequestDimension);
}

@unfreezed
abstract class InternalMedia with _$InternalMedia {
  InternalMedia._();

  factory InternalMedia({
    @JsonKey(name: "libraryId") required String libraryId,
    @JsonKey(name: "itemId") required String itemId,
    @JsonKey(name: "episodeId") required String? episodeId,
    @JsonKey(name: "sessionId") required String sessionId,
    @JsonKey(name: "title") required String title,
    @JsonKey(name: "subtitle") String? subtitle,
    @JsonKey(name: "author") String? author,
    @JsonKey(name: "narrator") String? narrator,
    @JsonKey(name: "series") String? series,
    @JsonKey(name: "seriesPosition") String? seriesPosition,
    @JsonKey(name: "cover") Uri? cover,
    @JsonKey(name: "coverAsset") CoverAsset? coverAsset,
    @JsonKey(name: "tracks") required List<InternalTrack> tracks,
    @JsonKey(name: "chapters") List<InternalChapter>? chapters,
    // Removed incorrect defaultValue: false
    @JsonKey(name: "duration") double? duration,
    @JsonKey(name: "local", defaultValue: false) required bool local,
    // SAF is for Android only
    @JsonKey(name: "saf") required bool saf,
  }) = _InternalMedia;

  factory InternalMedia.fromJson(Map<String, dynamic> json) => _$InternalMediaFromJson(json);

  String get id => episodeId ?? itemId;

  Uri? get playbackCoverUri => cover ?? coverAsset?.resolvedUri();

  Uri? get notificationCoverUri {
    return notificationArtworkUri(cover) ??
        coverAsset?.resolvedUri(
          width: notificationArtworkRequestDimension,
          height: notificationArtworkRequestDimension,
        );
  }

  MediaItem toMediaItem({Map<String, String>? artHeaders}) {
    final headers = artHeaders ?? coverAsset?.headers;

    return MediaItem(
      id: episodeId ?? itemId,
      album: (series != null && seriesPosition != null) ? '$series #$seriesPosition' : (series ?? ''),
      title: title,
      displayTitle: title,
      artist: author,
      // Maybe add current chapter via settings?
      displaySubtitle: subtitle,
      duration: totalDuration,
      isLive: false,
      artUri: notificationCoverUri,
      artHeaders: headers == null || headers.isEmpty ? null : headers,
    );
  }

  static const ProgressiveAudioSourceOptions _progressiveSourceOptions = ProgressiveAudioSourceOptions(
    androidExtractorOptions: AndroidExtractorOptions(constantBitrateSeekingEnabled: true),
  );

  static bool _isAdaptiveStream(Uri uri) {
    final lowerPath = uri.path.toLowerCase();
    final lowerFragment = uri.fragment.toLowerCase();
    return lowerPath.endsWith('.m3u8') ||
        lowerPath.endsWith('.mpd') ||
        lowerFragment.endsWith('.m3u8') ||
        lowerFragment.endsWith('.mpd');
  }

  AudioSource _buildAudioSource(
    Uri uri, {
    Map<String, String>? headers,
    required ProgressiveAudioSourceOptions options,
  }) {
    if (_isAdaptiveStream(uri)) {
      return AudioSource.uri(uri, headers: headers);
    }

    return ProgressiveAudioSource(uri, headers: headers, options: options);
  }

  List<AudioSource> toAudioSources({Map<String, String>? headers, bool enableIndexSeeking = false}) {
    if (local) {
      logger('Using local audio sources', tag: 'InternalMedia', level: InfoLevel.debug);
    }
    final effectiveHeaders = headers == null || headers.isEmpty ? null : headers;
    final options = enableIndexSeeking
        ? const ProgressiveAudioSourceOptions(
            androidExtractorOptions: AndroidExtractorOptions(
              mp3Flags: AndroidExtractorOptions.flagMp3EnableIndexSeeking,
            ),
          )
        : _progressiveSourceOptions;

    return tracks.map((track) {
      if (track.url == null) {
        throw ArgumentError('Track URL cannot be null for track index ${track.index}');
      }
      if (track.mimeType.isEmpty) {
        throw ArgumentError('Track mimeType cannot be empty for track index ${track.index}');
      }
      final url = track.url!;
      if (local) {
        final hasExplicitScheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*://').hasMatch(url);
        final isFileUri = url.startsWith('file://');

        if (saf || (hasExplicitScheme && !isFileUri)) {
          final uri = Uri.parse(url);
          final shouldAttachHeaders = uri.scheme == 'http' || uri.scheme == 'https';
          if (shouldAttachHeaders) {
            return _buildAudioSource(uri, headers: effectiveHeaders, options: options);
          }
          return _buildAudioSource(uri, options: options);
        }

        if (isFileUri) {
          final fileUri = Uri.parse(url);
          return _buildAudioSource(fileUri, options: options);
        }

        return _buildAudioSource(Uri.file(url), options: options);
      } else {
        final uri = Uri.parse(url);
        return _buildAudioSource(uri, headers: effectiveHeaders, options: options);
      }
    }).toList();
  }

  void populateFields() {
    tracks = tracks.toList();

    double currentStart = 0.0;
    for (int i = 0; i < tracks.length; i++) {
      final track = tracks[i];
      final start = track.start ?? currentStart;
      final end = track.end ?? (start + track.duration);
      tracks[i] = track.copyWith(start: start, end: end);
      currentStart = end;
    }
    duration = currentStart;
  }

  Duration get totalDuration {
    if (duration != null) {
      return Duration(microseconds: (duration! * 1e6).round());
    }
    final calculated = tracks.fold(0.0, (sum, track) => sum + track.duration);
    duration = calculated;
    return Duration(microseconds: (calculated * 1e6).round());
  }

  Duration offsetForTrack(int index) {
    if (index < 0 || index >= tracks.length) {
      throw RangeError('Index out of range: $index');
    }
    return tracks[index].start != null ? Duration(microseconds: (tracks[index].start! * 1e6).round()) : Duration.zero;
  }

  int getIndexForDuration(Duration duration) {
    double targetDuration = duration.inMicroseconds / 1e6;
    for (int i = 0; i < tracks.length; i++) {
      if (tracks[i].start != null && tracks[i].end != null) {
        final isLastTrack = i == tracks.length - 1;
        if (targetDuration >= tracks[i].start! &&
            (targetDuration < tracks[i].end! || (isLastTrack && targetDuration <= tracks[i].end!))) {
          return i;
        }
      }
    }
    return tracks.isNotEmpty ? tracks.length - 1 : -1;
  }

  Duration startDurationForTrack(int index) {
    if (index < 0 || index >= tracks.length) {
      throw RangeError('Index out of range: $index');
    }
    return Duration(microseconds: (tracks[index].start! * 1e6).round());
  }

  InternalChapter? getChapterForDuration(Duration duration) {
    if (chapters == null || chapters!.isEmpty) {
      return null;
    }
    double targetDuration = duration.inMicroseconds / 1e6;
    for (int i = 0; i < chapters!.length; i++) {
      final isLastChapter = i == chapters!.length - 1;
      if (chapters![i].start <= targetDuration &&
          (targetDuration < chapters![i].end || (isLastChapter && targetDuration <= chapters![i].end))) {
        return chapters![i];
      }
    }
    return null;
  }

  InternalChapter? getNextChapterForDuration(Duration duration) {
    if (chapters?.isEmpty ?? true) return null;

    final target = duration.inSecondsPrecise;

    int left = 0;
    int right = chapters!.length - 1;
    InternalChapter? result;

    while (left <= right) {
      final mid = (left + right) ~/ 2;
      final chapter = chapters![mid];

      if (chapter.start > target) {
        result = chapter;
        right = mid - 1;
      } else {
        left = mid + 1;
      }
    }

    return result;
  }

  InternalChapter? getPreviousChapterForDuration(Duration duration) {
    if (chapters?.isEmpty ?? true) return null;
    final target = duration.inSecondsPrecise;

    int left = 0;
    int right = chapters!.length - 1;
    InternalChapter? currentChapter;
    int currentIndex = -1;
    while (left <= right) {
      final mid = (left + right) ~/ 2;
      final chapter = chapters![mid];
      if (chapter.start <= target && target < chapter.end) {
        currentChapter = chapter;
        currentIndex = mid;
        break;
      } else if (chapter.start > target) {
        right = mid - 1;
      } else {
        left = mid + 1;
      }
    }
    if (currentChapter == null) return null;
    final secondsIntoChapter = target - currentChapter.start;
    if (secondsIntoChapter < 5.0) {
      return currentIndex > 0 ? chapters![currentIndex - 1] : null;
    } else {
      return currentChapter;
    }
  }
}

@freezed
abstract class InternalTrack with _$InternalTrack {
  const factory InternalTrack({
    @JsonKey(name: "index") required int index,
    @JsonKey(name: "duration") required double duration,
    @JsonKey(name: "url") required String? url,
    @JsonKey(name: "mimeType") required String mimeType,
    @JsonKey(name: "start") double? start,
    @JsonKey(name: "end") double? end,
  }) = _InternalTrack;

  factory InternalTrack.fromJson(Map<String, dynamic> json) => _$InternalTrackFromJson(json);
}

@freezed
abstract class InternalChapter with _$InternalChapter {
  const factory InternalChapter({
    @JsonKey(name: "start") required double start,
    @JsonKey(name: "end") required double end,
    @JsonKey(name: "title") required String title,
  }) = _InternalChapter;

  factory InternalChapter.fromJson(Map<String, dynamic> json) => _$InternalChapterFromJson(json);
}

@freezed
abstract class QueueItem with _$QueueItem {
  const factory QueueItem({
    @JsonKey(name: "itemId") required String itemId,
    @JsonKey(name: "episodeId") String? episodeId,
  }) = _QueueItem;

  factory QueueItem.fromJson(Map<String, dynamic> json) => _$QueueItemFromJson(json);
}

extension AbsAudioTrackInternalMapper on AudioTrack {
  InternalTrack toInternalTrack(String baseUrl, String sessionId, {int? localIndex}) {
    final tmpIndex = (index ?? localIndex)!;
    final isHls = mimeType.toLowerCase().contains('mpegurl');
    final baseUri = Uri.parse('${baseUrl.replaceFirst(RegExp(r'/+$'), '')}/');
    final streamUri = baseUri.resolve(processedContentUrl.replaceFirst(RegExp(r'^/+'), ''));
    return InternalTrack(
      index: tmpIndex,
      duration: duration,
      url: isHls ? streamUri.toString() : '${baseUri}public/session/$sessionId/track/$tmpIndex',
      mimeType: mimeType,
    );
  }
}

extension AbsChapterInternalMapper on Chapter {
  InternalChapter toInternalChapter() {
    return InternalChapter(start: start, end: end, title: title);
  }
}
