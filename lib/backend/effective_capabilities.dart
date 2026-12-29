import 'package:backend_core/backend_core.dart';

const Set<MediaKind> kAppSupportedMediaKinds = <MediaKind>{MediaKind.audiobook, MediaKind.ebook, MediaKind.podcast};

enum FeatureGateDenialReason {
  unsupportedByApp,
  unsupportedByBackend,
  missingAccountPermission,
  unsupportedByDevice,
  signedOut,
}

sealed class FeatureGate {
  const FeatureGate();

  const factory FeatureGate.allowed() = FeatureGateAllowed;
  const factory FeatureGate.denied(FeatureGateDenialReason reason) = FeatureGateDenied;

  bool get isAllowed => this is FeatureGateAllowed;
}

final class FeatureGateAllowed extends FeatureGate {
  const FeatureGateAllowed();
}

final class FeatureGateDenied extends FeatureGate {
  const FeatureGateDenied(this.reason);

  final FeatureGateDenialReason reason;
}

class AppDeviceCapabilities {
  const AppDeviceCapabilities({
    required this.isWeb,
    required this.supportsCast,
    required this.supportsCamera,
    required this.supportsShakeActions,
    required this.supportsCustomDownloadLocation,
  });

  final bool isWeb;
  final bool supportsCast;
  final bool supportsCamera;
  final bool supportsShakeActions;
  final bool supportsCustomDownloadLocation;
}

class EffectiveCapabilities {
  const EffectiveCapabilities({
    required this.backend,
    required this.permissions,
    required this.device,
    this.isSignedIn = true,
    this.appSupportedMediaKinds = kAppSupportedMediaKinds,
  });

  final BackendCapabilities backend;
  final AccountPermissions permissions;
  final AppDeviceCapabilities device;
  final bool isSignedIn;
  final Set<MediaKind> appSupportedMediaKinds;

  FeatureGate mediaGate(MediaKind kind) {
    if (!isSignedIn) {
      return const FeatureGate.denied(FeatureGateDenialReason.signedOut);
    }

    if (!appSupportedMediaKinds.contains(kind)) {
      return const FeatureGate.denied(FeatureGateDenialReason.unsupportedByApp);
    }

    if (!backend.supportsMedia(kind)) {
      return const FeatureGate.denied(FeatureGateDenialReason.unsupportedByBackend);
    }

    return const FeatureGate.allowed();
  }

  FeatureGate featureGate(
    BackendFeature feature, {
    bool requiresDownloadPermission = false,
    bool requiresUpdatePermission = false,
    bool requiresDeletePermission = false,
    bool requiresUploadPermission = false,
    bool requiresAdminRole = false,
    bool requiresNonWeb = false,
  }) {
    if (!isSignedIn) {
      return const FeatureGate.denied(FeatureGateDenialReason.signedOut);
    }

    if (!backend.supportsFeature(feature)) {
      return const FeatureGate.denied(FeatureGateDenialReason.unsupportedByBackend);
    }

    if (requiresNonWeb && device.isWeb) {
      return const FeatureGate.denied(FeatureGateDenialReason.unsupportedByDevice);
    }

    if (requiresAdminRole && !permissions.isAdmin) {
      return const FeatureGate.denied(FeatureGateDenialReason.missingAccountPermission);
    }

    if (requiresDownloadPermission && !permissions.canDownload) {
      return const FeatureGate.denied(FeatureGateDenialReason.missingAccountPermission);
    }

    if (requiresUpdatePermission && !permissions.canUpdate) {
      return const FeatureGate.denied(FeatureGateDenialReason.missingAccountPermission);
    }

    if (requiresDeletePermission && !permissions.canDelete) {
      return const FeatureGate.denied(FeatureGateDenialReason.missingAccountPermission);
    }

    if (requiresUploadPermission && !permissions.canUpload) {
      return const FeatureGate.denied(FeatureGateDenialReason.missingAccountPermission);
    }

    return const FeatureGate.allowed();
  }

  bool get canUseAudiobooks => mediaGate(MediaKind.audiobook).isAllowed;
  bool get canUseEbooks => mediaGate(MediaKind.ebook).isAllowed;
  bool get canUsePodcasts => mediaGate(MediaKind.podcast).isAllowed;
  bool get canUseMusic => mediaGate(MediaKind.music).isAllowed;
  bool get canUseVideo => mediaGate(MediaKind.video).isAllowed;

  bool get canBrowseLibrary => isSignedIn;
  bool get canSearch => featureGate(BackendFeature.search).isAllowed;
  bool get canShowPersonalizedShelves => featureGate(BackendFeature.personalizedShelves).isAllowed;
  bool get canShowCollections => featureGate(BackendFeature.collections).isAllowed;
  bool get canShowPlaylists => featureGate(BackendFeature.playlists).isAllowed;
  bool get canShowAuthors => featureGate(BackendFeature.authorsBrowse).isAllowed;
  bool get canShowSeries => featureGate(BackendFeature.seriesBrowse).isAllowed;
  bool get canShowNarrators => featureGate(BackendFeature.narratorsBrowse).isAllowed;
  bool get canShowLatestEpisodes => canUsePodcasts && featureGate(BackendFeature.latestEpisodes).isAllowed;
  bool get canAddPodcasts =>
      canUsePodcasts && featureGate(BackendFeature.podcastAdd, requiresAdminRole: true).isAllowed;
  bool get canShowStats => featureGate(BackendFeature.listeningStats).isAllowed;
  bool get canShowLibraryStats => isSignedIn && backend.management.supportsLibraryStats;
  bool get canOpenStats => canShowStats || canShowLibraryStats;
  bool get canShowBookmarks => featureGate(BackendFeature.bookmarks).isAllowed;
  bool get canDownload =>
      featureGate(BackendFeature.downloads, requiresDownloadPermission: true, requiresNonWeb: true).isAllowed;
  bool get canEditMetadata => featureGate(BackendFeature.itemMetadataEdit, requiresUpdatePermission: true).isAllowed;
  bool get canDeleteItems => featureGate(BackendFeature.itemDelete, requiresDeletePermission: true).isAllowed;
  bool get canUpload => featureGate(BackendFeature.uploads, requiresUploadPermission: true).isAllowed;
  bool get canOpenServerAdmin => featureGate(BackendFeature.serverAdmin, requiresAdminRole: true).isAllowed;
  bool get _isServerAdmin => isSignedIn && permissions.isAdmin;
  bool get canOpenServerLogs =>
      canOpenServerAdmin ||
      (_isServerAdmin && (backend.management.supportsServerLogs || backend.management.supportsLogLevel));
  bool get canOpenServerBackups => canOpenServerAdmin || (_isServerAdmin && backend.management.supportsServerBackups);
  bool get canOpenServerUsers => canOpenServerAdmin || (_isServerAdmin && backend.management.supportsServerInvites);
  bool get canOpenServerConfiguration =>
      canOpenServerAdmin || (_isServerAdmin && backend.management.supportsServerMaintenance);
  bool get hasAnyAdminServerSettings =>
      canOpenServerAdmin ||
      canOpenServerConfiguration ||
      canOpenServerLogs ||
      canOpenServerBackups ||
      canOpenServerUsers ||
      hasServerAdminTools;
  bool get canViewAccountRatings => featureGate(BackendFeature.itemRatings).isAllowed;
  bool get hasServerAdminTools =>
      _isServerAdmin && (backend.management.supportsServerInvites || backend.management.supportsServerMaintenance);
  bool get canCleanUpAuthors => canShowAuthors && backend.browse.supportsAuthorCleanup && permissions.canDelete;
  bool get canRenameSeries => canShowSeries && backend.browse.supportsSeriesRename && permissions.canUpdate;
  bool get canMatchAudiobookChapters =>
      canUseAudiobooks &&
      backend.management.supportsChapterEdit &&
      backend.management.supportsMetadataMatch &&
      permissions.canUpdate;
  bool get canManageListeningSessions =>
      canShowStats &&
      backend.playback.supportsListeningSessionsHistory &&
      backend.playback.supportsDeleteListeningSession;

  bool get hasServerOperations =>
      backend.management.supportsProcessingJobs ||
      backend.management.supportsLibraryScan ||
      backend.management.supportsMediaProcessing ||
      backend.management.supportsImportRules;

  bool get canManageConnectedDevices => featureGate(BackendFeature.connectedDevices).isAllowed;
  bool get canManageAccountTokens =>
      featureGate(BackendFeature.personalApiTokens).isAllowed ||
      featureGate(BackendFeature.readerSyncTokens).isAllowed ||
      featureGate(BackendFeature.recoveryCodes).isAllowed;
  bool get canManageHousehold =>
      featureGate(BackendFeature.householdSharing).isAllowed || featureGate(BackendFeature.householdMembers).isAllowed;
  bool get canCast => isSignedIn && device.supportsCast && backend.playback.supportsStreaming;
  bool get canPairWithQr =>
      isSignedIn && device.supportsCamera && backend.auth.supportsMethod(BackendAuthMethod.qrPairing);
}
