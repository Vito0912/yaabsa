import 'package:meta/meta.dart';

@immutable
class ServerConfigSnapshot {
  const ServerConfigSnapshot({
    this.libraryName = '',
    this.webUrl = '',
    this.opdsEnabled = false,
    this.opdsPageSize = 50,
    this.epub2ImportStrategy = '',
    this.importMode = '',
    this.scanCronExpression = '',
    this.parallelTranscodes = 1,
    this.disablePasswordLogin = false,
  });

  final String libraryName;
  final String webUrl;
  final bool opdsEnabled;
  final int opdsPageSize;
  final String epub2ImportStrategy;
  final String importMode;
  final String scanCronExpression;
  final int parallelTranscodes;
  final bool disablePasswordLogin;
}

@immutable
class ServerOrphansSummary {
  const ServerOrphansSummary({this.folderCount = 0, this.imageCount = 0, this.imageBytes = 0});

  final int folderCount;
  final int imageCount;
  final int imageBytes;
}

abstract interface class BackendServerConfigService {
  Future<ServerConfigSnapshot> getServerConfig();

  Future<void> updateServerConfig(Map<String, Object?> patch);

  Future<ServerOrphansSummary> getOrphans();

  Future<void> cleanStaleUploads();
}
