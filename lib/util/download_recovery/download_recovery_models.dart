import 'package:yaabsa/models/download_sidecar.dart';

enum DownloadRecoveryOwnership { recoverable, reauthenticationRequired, missingAccount, unverified }

class RecoveredFileEntry {
  const RecoveredFileEntry({
    required this.uriOrPath,
    required this.fileName,
    required this.sizeBytes,
    required this.isSaf,
    required this.rootUriOrPath,
    this.sidecarUriOrPath,
    this.downloadBasePath,
    this.safRelativeDirectory,
    this.sidecar,
  });

  final String uriOrPath;
  final String? sidecarUriOrPath;
  final String fileName;
  final int sizeBytes;
  final bool isSaf;
  final String rootUriOrPath;
  final String? downloadBasePath;
  final String? safRelativeDirectory;
  final DownloadSidecar? sidecar;
}

class DownloadRecoveryCandidate {
  const DownloadRecoveryCandidate({
    required this.candidateKey,
    required this.ownership,
    required this.title,
    required this.files,
    required this.isIgnored,
    this.userId,
    this.serverLabel,
    this.itemId,
    this.episodeId,
    this.coverUriOrPath,
  });

  final String candidateKey;
  final DownloadRecoveryOwnership ownership;
  final String? userId;
  final String? serverLabel;
  final String? itemId;
  final String? episodeId;
  final String title;
  final List<RecoveredFileEntry> files;
  final String? coverUriOrPath;
  final bool isIgnored;

  int get totalBytes => files.fold<int>(0, (sum, file) => sum + file.sizeBytes);

  DownloadRecoveryCandidate copyWith({bool? isIgnored, String? coverUriOrPath, List<RecoveredFileEntry>? files}) {
    return DownloadRecoveryCandidate(
      candidateKey: candidateKey,
      ownership: ownership,
      userId: userId,
      serverLabel: serverLabel,
      itemId: itemId,
      episodeId: episodeId,
      title: title,
      files: files ?? this.files,
      coverUriOrPath: coverUriOrPath ?? this.coverUriOrPath,
      isIgnored: isIgnored ?? this.isIgnored,
    );
  }
}

class DownloadRecoveryScanReport {
  const DownloadRecoveryScanReport({
    required this.candidates,
    required this.scannedRoots,
    required this.inaccessibleRoots,
  });

  final List<DownloadRecoveryCandidate> candidates;
  final List<String> scannedRoots;
  final List<String> inaccessibleRoots;
}

typedef RecoveryScanRoot = ({String rootId, bool isSaf, String? downloadBasePath});
