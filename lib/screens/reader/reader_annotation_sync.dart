part of 'reader.dart';

extension _ReaderAnnotationSync on _ReaderState {
  Future<void> _syncAnnotations({required bool isEpubMode, bool showFeedback = true}) async {
    final localizations = context.l10n;
    final canSyncAnnotations = ref
        .read(effectiveCapabilitiesProvider)
        .featureGate(BackendFeature.readerAnnotationsSync)
        .isAllowed;
    final annotationsService = ref.read(activeBackendProvider)?.readerAnnotations;
    if (!canSyncAnnotations || annotationsService == null) {
      if (showFeedback) {
        _showSnackBar(localizations.errorConnectionUnavailable);
      }
      return;
    }

    if (_annotationSyncInFlight) {
      return;
    }

    _annotationSyncInFlight = true;

    try {
      final List<InternalAnnotation> annotations;
      if (isEpubMode) {
        annotations = _epubAnnotations.map((a) {
          return InternalAnnotation(
            cfi: a.value,
            color: a.color,
            type: a.type == 'underline'
                ? AnnotationType.underline
                : a.type == 'bookmark'
                ? AnnotationType.bookmark
                : AnnotationType.highlight,
            text: a.note,
          );
        }).toList();
      } else {
        annotations = [..._pdfBookmarks, ..._pdfAnnotations.map((annotation) => annotation.toInternalAnnotation())];
      }

      final payload = annotations
          .map((annotation) {
            final ReaderAnnotationType? mappedType = switch (annotation.type) {
              AnnotationType.highlight => ReaderAnnotationType.highlight,
              AnnotationType.underline => ReaderAnnotationType.underline,
              AnnotationType.bookmark => ReaderAnnotationType.bookmark,
              null => null,
            };
            return ReaderAnnotation(
              cfi: annotation.cfi,
              text: annotation.text,
              color: annotation.color,
              opacity: annotation.opacity,
              thickness: annotation.thickness,
              type: mappedType,
            );
          })
          .toList(growable: false);

      await annotationsService.saveAnnotations(widget.itemId, payload);

      if (showFeedback) {
        _showSnackBar(localizations.readerAnnotationsSynced);
      }
    } catch (e, s) {
      logger(
        'Failed to sync annotations for ${widget.itemId}: $e\n$s',
        tag: 'ReaderAnnotations',
        level: InfoLevel.error,
      );
      if (showFeedback) {
        _showSnackBar(localizations.errorAnnotationsSyncFailed);
      }
    } finally {
      _annotationSyncInFlight = false;
    }
  }

  Future<bool> _loadAnnotationsFromApi({required bool isEpubMode, bool showFeedback = true}) async {
    final localizations = context.l10n;
    final canSyncAnnotations = ref
        .read(effectiveCapabilitiesProvider)
        .featureGate(BackendFeature.readerAnnotationsSync)
        .isAllowed;
    final annotationsService = ref.read(activeBackendProvider)?.readerAnnotations;
    if (!canSyncAnnotations || annotationsService == null) {
      if (showFeedback) {
        _showSnackBar(localizations.errorConnectionUnavailable);
      }
      return false;
    }

    final List<ReaderAnnotation> remoteAnnotations;
    try {
      remoteAnnotations = await annotationsService.fetchAnnotations(widget.itemId);
    } catch (e) {
      if (showFeedback) {
        _showSnackBar(localizations.errorAnnotationsLoadFailed);
      }
      return false;
    }

    if (remoteAnnotations.isEmpty) {
      if (showFeedback) {
        _showSnackBar(localizations.statusNoAnnotations);
      }
      return true;
    }

    final annotations = remoteAnnotations
        .map((annotation) {
          final AnnotationType? mappedType = switch (annotation.type) {
            ReaderAnnotationType.highlight => AnnotationType.highlight,
            ReaderAnnotationType.underline => AnnotationType.underline,
            ReaderAnnotationType.bookmark => AnnotationType.bookmark,
            null => null,
          };
          return InternalAnnotation(
            cfi: annotation.cfi,
            text: annotation.text,
            color: annotation.color,
            opacity: annotation.opacity,
            thickness: annotation.thickness,
            type: mappedType,
          );
        })
        .toList(growable: false);

    if (annotations.isEmpty) {
      if (showFeedback) {
        _showSnackBar(localizations.statusNoValidAnnotations);
      }
      return true;
    }

    if (!isEpubMode) {
      final parsedPdfAnnotations = annotations
          .where(_isPdfAnnotation)
          .map(PdfAnnotationEntry.fromInternalAnnotation)
          .whereType<PdfAnnotationEntry>()
          .toList(growable: false);

      _readerSetState(() {
        _pdfAnnotations = parsedPdfAnnotations;
        _pdfBookmarks = annotations.where((annotation) {
          if (annotation.type != AnnotationType.bookmark || !annotation.cfi.startsWith('pdf:bookmark:')) {
            return false;
          }

          final page = int.tryParse(annotation.cfi.substring('pdf:bookmark:'.length));
          return page != null && page > 0;
        }).toList();
      });

      if (showFeedback) {
        _showSnackBar(
          parsedPdfAnnotations.isEmpty
              ? localizations.statusNoPdfAnnotations
              : localizations.statusPdfAnnotationsLoaded(parsedPdfAnnotations.length),
        );
      }

      return true;
    }

    final epubAnnotations = annotations.where((annotation) => !_isPdfAnnotation(annotation)).toList(growable: false);
    if (epubAnnotations.isEmpty) {
      if (showFeedback) {
        _showSnackBar(localizations.statusNoEpubAnnotations);
      }
      return true;
    }

    try {
      _isApplyingRemoteAnnotations = true;

      final parsedEpubAnnotations = epubAnnotations.map((a) {
        return FoliateAnnotation(
          value: a.cfi,
          color: a.color ?? 'none',
          type: a.type == AnnotationType.underline
              ? 'underline'
              : a.type == AnnotationType.bookmark
              ? 'bookmark'
              : 'highlight',
          note: a.text,
        );
      }).toList();

      _readerSetState(() {
        _epubAnnotations = parsedEpubAnnotations;
      });

      for (final annotation in parsedEpubAnnotations) {
        if (annotation.type != 'bookmark') {
          await epubController.addAnnotation(annotation);
        }
      }
    } catch (e, s) {
      logger(
        'Failed to apply EPUB annotations for ${widget.itemId}: $e\n$s',
        tag: 'ReaderAnnotations',
        level: InfoLevel.error,
      );
      if (showFeedback) {
        _showSnackBar(localizations.errorAnnotationsLoadFailed);
      }
      return false;
    } finally {
      _isApplyingRemoteAnnotations = false;
    }

    if (showFeedback) {
      _showSnackBar(localizations.statusEpubAnnotationsLoaded);
    }

    return true;
  }
}
