import 'dart:io';

import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/routes/library_item_api.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/components/common/cover_loading_placeholder.dart';
import 'package:yaabsa/components/common/cover_placeholder.dart';
import 'package:yaabsa/components/common/local_cover_image.dart';

final Map<String, bool> _localCoverPathExistsCache = <String, bool>{};

bool _cachedLocalFileExists(String path) {
  final cached = _localCoverPathExistsCache[path];
  if (cached != null) {
    return cached;
  }

  final exists = File(path).existsSync();
  if (_localCoverPathExistsCache.length >= 1000) {
    _localCoverPathExistsCache.clear();
  }
  _localCoverPathExistsCache[path] = exists;
  return exists;
}

extension LibraryItemApiCoverWidget on LibraryItemApi {
  Widget getLibraryItemCover(
    String id, {
    LibraryItem? item,
    double? width,
    double? height,
    double? cacheWidth,
    double? cacheHeight,
  }) {
    if (item != null && !item.hasCover) {
      return const CoverPlaceholder();
    }

    final localCoverUri = resolveLocalCoverUri(item);
    if (!kIsWeb && localCoverUri != null) {
      return LocalCoverImage(
        coverPath: localCoverUri.toString(),
        cacheKey: 'library-item:$id',
        placeholder: const CoverPlaceholder(),
        width: width,
        height: height,
        cacheWidth: cacheWidth?.round(),
        cacheHeight: cacheHeight?.round(),
        fit: BoxFit.cover,
      );
    }

    final uri = getCoverUri(id, item: item, width: cacheWidth ?? width, height: cacheHeight ?? height);

    return CachedNetworkImage(
      imageUrl: uri.toString(),
      httpHeaders: Map<String, String>.from(dio.options.headers),
      width: width,
      height: height,
      memCacheWidth: cacheWidth?.round(),
      memCacheHeight: cacheHeight?.round(),
      fit: BoxFit.cover,
      fadeInDuration: const Duration(milliseconds: 120),
      fadeOutDuration: const Duration(milliseconds: 70),
      placeholder: (context, url) => const CoverLoadingPlaceholder(),
      errorBuilder: (context, url, error) => const CoverPlaceholder(),
    );
  }

  Uri getResolvedCoverUri(String id, {LibraryItem? item, double? width, double? height, bool raw = false}) {
    final localCoverUri = resolveLocalCoverUri(item);
    if (localCoverUri != null) {
      return localCoverUri;
    }

    return getCoverUri(id, item: item, width: width, height: height, raw: raw);
  }

  Uri? resolveLocalCoverUri(LibraryItem? item) {
    if (kIsWeb) {
      return null;
    }

    final rawCoverPath = item?.coverPath?.trim();
    if (rawCoverPath == null || rawCoverPath.isEmpty) {
      return null;
    }

    if (!kIsWeb && Platform.isWindows && RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(rawCoverPath)) {
      if (_cachedLocalFileExists(rawCoverPath)) {
        return File(rawCoverPath).uri;
      }

      return null;
    }

    final parsed = Uri.tryParse(rawCoverPath);
    if (parsed == null) {
      return null;
    }

    if (parsed.scheme.isEmpty) {
      if (_cachedLocalFileExists(rawCoverPath)) {
        return File(rawCoverPath).uri;
      }

      return null;
    }

    if (parsed.scheme == 'file' || parsed.scheme == 'content' || parsed.scheme == 'urlbookmark') {
      return parsed;
    }

    return null;
  }
}
