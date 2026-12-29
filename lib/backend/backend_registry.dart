import 'package:backend_abs/api/me/server.dart';
import 'package:backend_abs/backend_abs.dart';
import 'package:backend_audiosilo/backend_audiosilo.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/backend_storyteller.dart';
import 'package:dio/dio.dart';
import 'package:yaabsa/backend/account_record.dart';
import 'package:yaabsa/backend/client_identity.dart';
import 'package:yaabsa/util/network/dio_factory.dart';

typedef BackendFactory = MediaBackend Function({
  required LocalAccountRecord account,
  required Dio dio,
  required String? authToken,
});

typedef BackendReachabilityProber = Future<bool> Function({
  required String baseUrl,
  Map<String, String>? headers,
  String? bearerToken,
});

typedef BackendDetector = Future<ServerProbeResult?> Function({required String baseUrl, Map<String, String>? headers});

class BackendDescriptor {
  const BackendDescriptor({
    required this.typeId,
    required this.displayName,
    required this.defaultCapabilities,
    required this.createBackend,
    required this.probeReachability,
    required this.detectServer,
    this.iconAssetPath,
    this.connectTimeout = const Duration(seconds: 3),
  });

  final BackendTypeId typeId;
  final String displayName;
  final String? iconAssetPath;
  final Duration connectTimeout;
  final BackendCapabilities defaultCapabilities;
  final BackendFactory createBackend;
  final BackendReachabilityProber probeReachability;
  final BackendDetector detectServer;
}

class BackendRegistry {
  static final Map<String, Duration> _defaultConnectTimeouts = <String, Duration>{
    for (final descriptor in defaultDescriptors()) descriptor.typeId.value: descriptor.connectTimeout,
  };

  static Duration connectTimeoutFor(BackendTypeId backendType) {
    return _defaultConnectTimeouts[backendType.value] ?? const Duration(seconds: 3);
  }

  BackendRegistry({List<BackendDescriptor>? descriptors}) {
    final initial = descriptors ?? defaultDescriptors();
    for (final descriptor in initial) {
      register(descriptor);
    }
  }

  final Map<String, BackendDescriptor> _descriptors = <String, BackendDescriptor>{};

  void register(BackendDescriptor descriptor) {
    _descriptors[descriptor.typeId.value] = descriptor;
  }

  List<BackendDescriptor> get descriptors => _descriptors.values.toList(growable: false);

  BackendDescriptor? descriptorFor(BackendTypeId typeId) {
    return _descriptors[typeId.value];
  }

  MediaBackend createBackend({required LocalAccountRecord account, required Dio dio, required String? authToken}) {
    final descriptor = _descriptors[account.backendType.value];
    if (descriptor == null) {
      throw BackendUnsupportedException('Unknown backend type: ${account.backendType.value}');
    }

    return descriptor.createBackend(account: account, dio: dio, authToken: authToken);
  }

  MediaBackend createUnauthenticatedBackend({
    required BackendTypeId backendType,
    required String baseUrl,
    required Dio dio,
    BackendCapabilities? capabilities,
    String? serverVersion,
    Map<String, String>? customHeaders,
    String? authToken,
  }) {
    final effectiveHeaders = customHeaders == null || customHeaders.isEmpty ? null : customHeaders;
    final tempAccount = LocalAccountRecord(
      localAccountId: '',
      backendType: backendType,
      remoteUserId: '',
      username: '',
      server: Server.fromExternalAddress(
        externalAddress: baseUrl,
        headers: effectiveHeaders,
        activeConnection: ServerConnection.external,
      ),
      serverVersion: serverVersion,
      permissions: const AccountPermissions(),
      capabilitiesSnapshot: capabilities,
    );

    return createBackend(account: tempAccount, dio: dio, authToken: authToken);
  }

  Future<bool> probeReachability({
    required BackendTypeId backendType,
    required String baseUrl,
    Map<String, String>? headers,
    String? bearerToken,
  }) async {
    final descriptor = _descriptors[backendType.value];
    if (descriptor == null) {
      return false;
    }

    return descriptor.probeReachability(baseUrl: baseUrl, headers: headers, bearerToken: bearerToken);
  }

  Future<BackendTypeId?> detectBackendType({required String baseUrl, Map<String, String>? headers}) async {
    final probe = await probeServer(baseUrl: baseUrl, headers: headers);
    return probe?.backendTypeId;
  }

  Future<ServerProbeResult?> probeServer({
    required String baseUrl,
    BackendTypeId? expectedType,
    Map<String, String>? headers,
  }) async {
    if (expectedType != null) {
      final descriptor = _descriptors[expectedType.value];
      if (descriptor == null) {
        return null;
      }

      return descriptor.detectServer(baseUrl: baseUrl, headers: headers);
    }

    final results = await Future.wait<ServerProbeResult?>(
      _descriptors.values.map((descriptor) => descriptor.detectServer(baseUrl: baseUrl, headers: headers)),
    );
    for (final result in results) {
      if (result != null) {
        return result;
      }
    }

    return null;
  }

  static List<BackendDescriptor> defaultDescriptors() {
    return <BackendDescriptor>[
      BackendDescriptor(
        typeId: BackendTypeId.abs,
        displayName: 'Audiobookshelf',
        iconAssetPath: 'assets/backends/audiobookshelf.svg',
        defaultCapabilities: buildAbsCapabilities(),
        createBackend: ({required LocalAccountRecord account, required Dio dio, required String? authToken}) {
          final baseUrl = account.server?.url ?? '';
          return AbsBackend(
            dio: dio,
            baseUrl: baseUrl,
            authToken: authToken,
            serverVersion: account.serverVersion,
            capabilities: account.capabilitiesSnapshot ?? buildAbsCapabilities(serverVersion: account.serverVersion),
            customHeaders: account.server?.headers,
          );
        },
        probeReachability: _probeAbsReachability,
        detectServer: _detectAbsServer,
      ),
      BackendDescriptor(
        typeId: BackendTypeId.audiosilo,
        displayName: 'AudioSilo',
        iconAssetPath: 'assets/backends/audiosilo.svg',
        connectTimeout: const Duration(seconds: 10),
        defaultCapabilities: audioSiloMvpCapabilities,
        createBackend: ({required LocalAccountRecord account, required Dio dio, required String? authToken}) {
          final baseUrl = account.server?.url ?? '';
          return AudioSiloBackend(
            dio: dio,
            baseUrl: baseUrl,
            authToken: authToken,
            serverVersion: account.serverVersion,
            capabilities: account.capabilitiesSnapshot ?? audioSiloMvpCapabilities,
            customHeaders: account.server?.headers,
            clientName: getBackendClientName(),
            clientVersion: getBackendClientVersion(),
            deviceName: getBackendDeviceName(),
          );
        },
        probeReachability: _probeAudioSiloReachability,
        detectServer: _detectAudioSiloServer,
      ),
      BackendDescriptor(
        typeId: BackendTypeId.storyteller,
        displayName: 'Storyteller',
        iconAssetPath: 'assets/backends/storyteller.png',
        defaultCapabilities: storytellerMvpCapabilities,
        createBackend: ({required LocalAccountRecord account, required Dio dio, required String? authToken}) {
          final baseUrl = account.server?.url ?? '';
          return StorytellerBackend(
            dio: dio,
            baseUrl: baseUrl,
            authToken: authToken,
            serverVersion: account.serverVersion,
            capabilities: account.capabilitiesSnapshot ?? storytellerMvpCapabilities,
            customHeaders: account.server?.headers,
          );
        },
        probeReachability: _probeStorytellerReachability,
        detectServer: _detectStorytellerServer,
      ),
    ];
  }
}

Dio _createProbeDio({
  required String baseUrl,
  Map<String, String>? headers,
  String? bearerToken,
  Duration connectTimeout = const Duration(seconds: 3),
}) {
  final normalizedUrl = normalizeServerUrl(baseUrl) ?? baseUrl;
  final requestHeaders = buildAuthHeaders(customHeaders: headers, bearerToken: bearerToken);

  return createNativeDio(
    options: BaseOptions(
      baseUrl: normalizedUrl,
      connectTimeout: connectTimeout,
      receiveTimeout: const Duration(seconds: 3),
      headers: requestHeaders.isEmpty ? null : requestHeaders,
    ),
  );
}

Future<bool> _probeAbsReachability({required String baseUrl, Map<String, String>? headers, String? bearerToken}) async {
  final dio = _createProbeDio(baseUrl: baseUrl, headers: headers, bearerToken: bearerToken);
  final backend = AbsBackend(dio: dio, baseUrl: baseUrl, authToken: bearerToken, customHeaders: headers);
  try {
    return await backend.auth.ping();
  } finally {
    await backend.dispose();
  }
}

Future<ServerProbeResult?> _detectAbsServer({required String baseUrl, Map<String, String>? headers}) {
  final dio = _createProbeDio(baseUrl: baseUrl, headers: headers);
  return _detectServer(AbsBackend(dio: dio, baseUrl: baseUrl, customHeaders: headers));
}

Future<bool> _probeAudioSiloReachability({
  required String baseUrl,
  Map<String, String>? headers,
  String? bearerToken,
}) async {
  final dio = _createProbeDio(
    baseUrl: baseUrl,
    headers: headers,
    bearerToken: bearerToken,
    connectTimeout: BackendRegistry.connectTimeoutFor(BackendTypeId.audiosilo),
  );
  final backend = AudioSiloBackend(dio: dio, baseUrl: baseUrl, authToken: bearerToken, customHeaders: headers);
  try {
    return await backend.auth.ping();
  } finally {
    await backend.dispose();
  }
}

Future<ServerProbeResult?> _detectAudioSiloServer({required String baseUrl, Map<String, String>? headers}) {
  final dio = _createProbeDio(
    baseUrl: baseUrl,
    headers: headers,
    connectTimeout: BackendRegistry.connectTimeoutFor(BackendTypeId.audiosilo),
  );
  return _detectServer(AudioSiloBackend(dio: dio, baseUrl: baseUrl, customHeaders: headers));
}

Future<bool> _probeStorytellerReachability({
  required String baseUrl,
  Map<String, String>? headers,
  String? bearerToken,
}) async {
  final dio = _createProbeDio(baseUrl: baseUrl, headers: headers, bearerToken: bearerToken);
  final backend = StorytellerBackend(dio: dio, baseUrl: baseUrl, authToken: bearerToken, customHeaders: headers);
  try {
    return await backend.auth.ping();
  } finally {
    await backend.dispose();
  }
}

Future<ServerProbeResult?> _detectStorytellerServer({required String baseUrl, Map<String, String>? headers}) {
  final dio = _createProbeDio(baseUrl: baseUrl, headers: headers);
  return _detectServer(StorytellerBackend(dio: dio, baseUrl: baseUrl, customHeaders: headers));
}

Future<ServerProbeResult?> _detectServer(MediaBackend backend) async {
  try {
    return await backend.auth.probeServer();
  } on BackendException {
    return null;
  } finally {
    await backend.dispose();
  }
}
