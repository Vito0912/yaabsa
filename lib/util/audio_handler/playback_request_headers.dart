import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/models/internal_media.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/provider/player/session_provider.dart';
import 'package:yaabsa/util/network/request_headers.dart';

Map<String, String> playbackRequestHeaders(ProviderContainer container, InternalMedia? media) {
  final user = container.read(currentUserProvider).value;
  final binding = container.read(sessionRepositoryProvider).currentSessionBinding;
  if (binding != null && binding.session.userId != user?.id) {
    return const <String, String>{};
  }

  final isHls = media?.tracks.any((track) => track.mimeType.toLowerCase().contains('mpegurl')) ?? false;
  final trackHeaders = <String, String>{};
  final handle = binding?.handle;
  if (handle != null) {
    for (final track in handle.tracks) {
      trackHeaders.addAll(track.headers);
    }
  }

  final usesBearer = trackHeaders.entries.any(
    (entry) => entry.key.toLowerCase() == 'authorization' && entry.value.toLowerCase().startsWith('bearer '),
  );
  final requiresAuth = isHls || usesBearer;
  if (requiresAuth) {
    trackHeaders.removeWhere((key, _) => key.toLowerCase() == 'authorization');
    final account = container.read(activeAccountProvider).value;
    if (user != null && account?.localAccountId == user.id) {
      final backend = container.read(activeBackendProvider);
      if (backend != null) {
        trackHeaders.addAll(backend.playback.currentRequestHeaders);
      }
    }
  }

  final useUserToken = requiresAuth && !trackHeaders.containsKey('Authorization');
  return buildRequestHeaders(
    serverHeaders: user?.server?.headers,
    additionalHeaders: trackHeaders,
    bearerToken: useUserToken ? user?.preferredAuthToken : null,
  );
}
