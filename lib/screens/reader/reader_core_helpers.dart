part of 'reader.dart';

extension _ReaderCoreHelpers on _ReaderState {
  Future<void> _refreshStoredProgress() async {
    final requestToken = ++_progressRefreshToken;
    final itemId = widget.itemId;
    final userId = _api?.user?.id;
    final backendEbooks = _api == null ? ref.read(activeBackendProvider)?.ebooks : null;

    if (backendEbooks != null) {
      EbookAsset? resolvedAsset;
      String? remoteLocation;
      int? remoteVersion;

      try {
        resolvedAsset = await backendEbooks.resolveEbookAsset(itemId);
      } catch (e, s) {
        logger('Failed to resolve backend ebook asset for $itemId: $e\n$s', tag: 'Reader', level: InfoLevel.warning);
      }

      try {
        final readingProgress = await backendEbooks.fetchReadingProgress(itemId);
        if (readingProgress != null) {
          remoteVersion = readingProgress.version;
          if (readingProgress.location.trim().isNotEmpty) {
            remoteLocation = readingProgress.location;
          }
        }
      } catch (e, s) {
        logger('Failed to fetch backend reading progress for $itemId: $e\n$s', tag: 'Reader', level: InfoLevel.warning);
      }

      if (!mounted || requestToken != _progressRefreshToken) {
        return;
      }

      _readerSetState(() {
        _resolvedEbookAsset = resolvedAsset ?? _resolvedEbookAsset;
        _resolvedEbookProgressVersion = remoteVersion ?? _resolvedEbookProgressVersion;
        if (remoteLocation != null) {
          _resolvedEbookLocation = remoteLocation;
        }
        _loadingEbookAsset = false;
      });
      return;
    }

    final pendingLocation = userId == null ? null : await audioHandler.pendingEpubLocation(userId, itemId);

    if (!mounted || requestToken != _progressRefreshToken) {
      return;
    }

    final progress = await ref.read(mediaProgressProvider.notifier).fetchOrRefreshIndividualProgress(itemId);

    if (!mounted || requestToken != _progressRefreshToken) {
      return;
    }

    final refreshedLocation = pendingLocation ?? progress?.ebookLocation;

    if (_resolvedEbookLocation == refreshedLocation) {
      return;
    }

    _readerSetState(() {
      _resolvedEbookLocation = refreshedLocation;
    });
  }

  void _resetPdfState() {
    _lastSyncedPdfPageNumber = null;
    _pdfAnnotations = const <PdfAnnotationEntry>[];
    _pdfBookmarks = [];
    _hoveredPdfAnnotationCfi = null;
  }

  String _ebookUrl(User user) {
    if (_api == null) {
      final assetUrl = _resolvedEbookAsset?.downloadUri;
      if (assetUrl != null && assetUrl.isNotEmpty) {
        return assetUrl;
      }
    }

    return '${user.server!.url}/api/items/${widget.itemId}/ebook';
  }

  String _normalizeEbookFormat(String? format) {
    return format?.trim().toLowerCase() ?? '';
  }

  _ReaderRenderMode _resolveReaderMode(LibraryItem item) {
    final bookMedia = item.media?.bookMedia;
    final candidates = <String?>[
      if (_api == null) _resolvedEbookAsset?.format,
      bookMedia?.ebookFile?.ebookFormat,
      bookMedia?.ebookFormat,
      bookMedia?.ebookFile?.metadata.ext,
      if (_api != null) _resolvedEbookAsset?.format,
    ];

    for (final candidate in candidates) {
      final normalized = _normalizeEbookFormat(candidate);

      if (normalized.isEmpty) {
        continue;
      }

      if (normalized == 'pdf') {
        return _ReaderRenderMode.pdf;
      }
      if (normalized == 'epub') {
        return _ReaderRenderMode.epub;
      }
    }

    return _ReaderRenderMode.epub;
  }

  int _parseStoredPdfPage(String? ebookLocation) {
    if (ebookLocation == null || ebookLocation.trim().isEmpty) {
      return 1;
    }

    final page = int.tryParse(ebookLocation.trim());

    if (page == null || page < 1) {
      return 1;
    }

    return page;
  }

  String _colorToHex(Color color, {bool allowNone = false}) {
    if (allowNone && color == Colors.transparent) {
      return 'none';
    }

    final argb = color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase();

    return '#${argb.substring(2)}';
  }

  void _showSnackBar(String message) {
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), duration: _kSnackBarDuration));
  }

  bool _isPdfAnnotation(InternalAnnotation annotation) {
    return isPdfAnnotationCfi(annotation.cfi);
  }

  Color _parseStoredColor(String? color, {required Color fallback}) {
    if (color == null || color.isEmpty) {
      return fallback;
    }
    if (color == 'none') {
      return Colors.transparent;
    }
    if (!color.startsWith('#') || color.length != 7) {
      return fallback;
    }

    final parsed = int.tryParse(color.substring(1), radix: 16);

    if (parsed == null) {
      return fallback;
    }

    return Color(0xFF000000 | parsed);
  }

  Color _applyOpacity(Color color, double opacity) {
    final alpha = (opacity.clamp(0.0, 1.0) * 255).round();

    return color.withAlpha(alpha);
  }

  void _scheduleAutoAnnotationSync({required bool isEpubMode}) {
    if (_isApplyingRemoteAnnotations) {
      return;
    }

    _annotationsSyncDebounce?.cancel();
    _annotationsSyncDebounce = Timer(const Duration(milliseconds: 900), () {
      if (!mounted) {
        return;
      }

      unawaited(_syncAnnotations(isEpubMode: isEpubMode, showFeedback: false));
    });
  }

  void _triggerAutoAnnotationLoadIfNeeded({required bool isEpubMode}) {
    if (_autoAnnotationLoadStarted) {
      return;
    }

    _autoAnnotationLoadStarted = true;
    unawaited(() async {
      final loaded = await _loadAnnotationsFromApi(isEpubMode: isEpubMode, showFeedback: false);

      if (!loaded && mounted && isEpubMode) {
        _autoAnnotationLoadStarted = false;
      }
    }());
  }

  Future<void> _syncEpubProgress({required String location, required double progress}) async {
    if (!mounted || audioHandler.isReaderSpeechFor(widget.itemId)) {
      return;
    }
    if (location.trim().isEmpty) {
      return;
    }

    ref
        .read(mediaProgressProvider.notifier)
        .applyLocalEbookProgressUpdate(libraryItemId: widget.itemId, ebookLocation: location, ebookProgress: progress);

    _throttleProgressSync(location: location, progress: progress);
  }

  Future<void> _syncPdfProgress({required int pageNumber}) async {
    if (!mounted) {
      return;
    }
    if (pageNumber < 1 || _lastSyncedPdfPageNumber == pageNumber) {
      return;
    }

    if (!_pdfController.isReady) {
      return;
    }

    final pageCount = _pdfController.pageCount;
    final progress = pageCount <= 0 ? 0.0 : (pageNumber / pageCount).clamp(0.0, 1.0).toDouble();

    _lastSyncedPdfPageNumber = pageNumber;

    _readerSetState(() {
      _currentPdfPage = pageNumber;
    });

    ref
        .read(mediaProgressProvider.notifier)
        .applyLocalEbookProgressUpdate(
          libraryItemId: widget.itemId,
          ebookLocation: '$pageNumber',
          ebookProgress: progress,
        );

    _throttleProgressSync(location: '$pageNumber', progress: progress);
  }

  void _onEpubRelocated(FoliateLocation location) {
    if (!mounted) {
      return;
    }

    final currentLocation = location.cfi;

    if (currentLocation == null) {
      return;
    }

    _readerSetState(() {
      _currentEpubLocation = location;
    });

    if (_lastSyncedEpubCfi == currentLocation) {
      return;
    }

    _lastSyncedEpubCfi = currentLocation;

    _triggerAutoAnnotationLoadIfNeeded(isEpubMode: true);
    unawaited(_syncEpubProgress(location: currentLocation, progress: location.fraction));

    logger(
      'Epub relocated: $currentLocation, progress: ${location.fraction}',
      level: InfoLevel.debug,
      tag: 'EpubReader',
    );
  }
}
