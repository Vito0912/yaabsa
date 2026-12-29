import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yaabsa/models/internal_media.dart';

part 'download_sidecar.freezed.dart';
part 'download_sidecar.g.dart';

@freezed
abstract class DownloadSidecar with _$DownloadSidecar {
  const DownloadSidecar._();

  const factory DownloadSidecar({
    @JsonKey(name: 'schemaVersion') @Default(1) int schemaVersion,
    @JsonKey(name: 'itemId') required String itemId,
    @JsonKey(name: 'episodeId') String? episodeId,
    @JsonKey(name: 'libraryId') String? libraryId,
    @JsonKey(name: 'userId') required String userId,
    @JsonKey(name: 'backendType') String? backendType,
    @JsonKey(name: 'serverId') String? serverId,
    @JsonKey(name: 'serverUrl') String? serverUrl,
    @JsonKey(name: 'serverHost') String? serverHost,
    @JsonKey(name: 'serverPort') int? serverPort,
    @JsonKey(name: 'serverSsl') bool? serverSsl,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'fileInode') String? fileInode,
    @JsonKey(name: 'fileId') String? fileId,
    @JsonKey(name: 'fileIndex') required int fileIndex,
    @JsonKey(name: 'fileKind') required String fileKind,
    @JsonKey(name: 'fileName') String? fileName,
    @JsonKey(name: 'fileMimeType') String? fileMimeType,
    @JsonKey(name: 'coverPath') String? coverPath,
    @JsonKey(name: 'createdAt') required int createdAtEpochMs,
    @JsonKey(name: 'downloadType') String? downloadType,
    @JsonKey(name: 'expectedFileCount') int? expectedFileCount,
    @JsonKey(name: 'fileSize') int? fileSize,
    @JsonKey(name: 'track') InternalTrack? track,
    @JsonKey(name: 'itemSnapshot') Map<String, dynamic>? itemSnapshot,
    @JsonKey(name: 'mediaItemSnapshot') Map<String, dynamic>? mediaItemSnapshot,
    @JsonKey(name: 'episodeSnapshot') Map<String, dynamic>? episodeSnapshot,
  }) = _DownloadSidecar;

  String? get resolvedFileId => fileId ?? fileInode;

  String get resolvedBackendType => backendType ?? 'abs';

  factory DownloadSidecar.fromJson(Map<String, dynamic> json) => _$DownloadSidecarFromJson(json);
}
