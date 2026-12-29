import 'package:backend_core/backend_core.dart' show BackendProgressEditService;
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/components/app/item/book_collection_membership_dialog.dart';
import 'package:yaabsa/components/app/item/book_playlist_membership_dialog.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:backend_abs/api/library_items/episode.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:backend_abs/api/me/media_progress.dart';
import 'package:backend_abs/api/routes/abs_api.dart';
import 'package:yaabsa/components/common/managed_list_operations.dart';
import 'package:yaabsa/provider/common/media_progress_provider.dart';
import 'package:yaabsa/provider/common/collection_provider.dart';
import 'package:yaabsa/provider/core/user_providers.dart';
import 'package:yaabsa/util/l10n.dart';

Episode? selectablePodcastEpisode(LibraryItem item) {
  if (!supportsPodcastEpisodeFinishedProgressUpdates(item)) {
    return null;
  }
  return item.recentEpisode ?? item.media?.podcastMedia?.episodes?.singleOrNull;
}

String libraryItemSelectionKey(LibraryItem item) {
  return mediaProgressKey(item.id, selectablePodcastEpisode(item)?.id);
}

bool isBulkSelectableLibraryItem(LibraryItem item) {
  return item.collapsedSeries == null &&
      (supportsFinishedProgressUpdates(item) || selectablePodcastEpisode(item) != null);
}

bool supportsFinishedProgressUpdates(LibraryItem item) {
  return item.mediaType == 'book' || item.media?.bookMedia != null;
}

bool supportsPodcastEpisodeFinishedProgressUpdates(LibraryItem item) {
  return item.mediaType == 'podcast' || item.media?.podcastMedia != null;
}

bool canAddLibraryItemToPlaylist(LibraryItem item, String? currentUserId) {
  final libraryId = item.libraryId;
  return supportsFinishedProgressUpdates(item) &&
      libraryId != null &&
      libraryId.isNotEmpty &&
      currentUserId != null &&
      currentUserId.isNotEmpty;
}

bool canAddLibraryItemToCollection(LibraryItem item, {required bool canUpdate}) {
  final libraryId = item.libraryId;
  return supportsFinishedProgressUpdates(item) && libraryId != null && libraryId.isNotEmpty && canUpdate;
}

Future<void> addLibraryItemToPlaylist({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
  required String? currentUserId,
}) async {
  if (!canAddLibraryItemToPlaylist(item, currentUserId)) {
    return;
  }

  await showBookPlaylistMembershipDialog(context: context, item: item);
}

Future<void> addLibraryItemToCollection({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
  required bool canUpdate,
}) async {
  if (!canAddLibraryItemToCollection(item, canUpdate: canUpdate)) {
    return;
  }

  if (!ref.read(collectionMembershipEditingAllowedProvider)) return;
  await showBookCollectionMembershipDialog(context: context, item: item);
}

bool isLibraryItemFinished(LibraryItem item, Map<String, MediaProgress> progressByKey) {
  if (!supportsFinishedProgressUpdates(item)) {
    return false;
  }
  return progressByKey[item.id]?.isFinished ?? false;
}

bool isPodcastEpisodeFinished({
  required LibraryItem item,
  required Episode episode,
  required Map<String, MediaProgress> progressByKey,
}) {
  if (!supportsPodcastEpisodeFinishedProgressUpdates(item)) {
    return false;
  }
  return progressByKey[mediaProgressKey(item.id, episode.id)]?.isFinished ?? false;
}

bool areAllSupportedLibraryItemsFinished(List<LibraryItem> items, Map<String, MediaProgress> progressByKey) {
  var hasSupportedItems = false;
  for (final item in items) {
    if (!isBulkSelectableLibraryItem(item)) {
      continue;
    }

    hasSupportedItems = true;
    if (!(progressByKey[libraryItemSelectionKey(item)]?.isFinished ?? false)) {
      return false;
    }
  }

  return hasSupportedItems;
}

Future<void> markMediaAsFinished({
  required BuildContext context,
  required WidgetRef ref,
  required String libraryItemId,
  required String title,
  String? episodeId,
}) async {
  await runManagedListMutation(
    context: context,
    action: () async {
      final api = ref.read(absApiProvider);
      if (api == null) {
        final progressEdit = _backendProgressEdit(ref);
        if (progressEdit == null) {
          throw Exception('API not available');
        }

        await progressEdit.editProgress(itemId: libraryItemId, episodeId: episodeId, isFinished: true);
        await ref
            .read(mediaProgressProvider.notifier)
            .fetchOrRefreshIndividualProgress(libraryItemId, episodeId: episodeId);
        return;
      }

      await api.getMeApi().patchMediaProgress(
        libraryItemId,
        episodeId: episodeId,
        updatePayload: const <String, dynamic>{'isFinished': true},
      );
      await ref
          .read(mediaProgressProvider.notifier)
          .fetchOrRefreshIndividualProgress(libraryItemId, episodeId: episodeId);
    },
    successMessage: context.l10n.statusNamedProgressMarkedFinished(title),
    errorFallback: context.l10n.errorMarkNamedProgressFinishedFailed(title),
  );
}

Future<void> _setLibraryItemFinishedState({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
  required bool isFinished,
}) async {
  if (!supportsFinishedProgressUpdates(item)) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.l10n.errorProgressUpdatesAudiobooksOnly)));
    return;
  }

  if (isFinished) {
    await markMediaAsFinished(context: context, ref: ref, libraryItemId: item.id, title: item.title);
    return;
  }

  await runManagedListMutation(
    context: context,
    action: () async {
      final api = ref.read(absApiProvider);
      if (api == null) {
        final progressEdit = _backendProgressEdit(ref);
        if (progressEdit == null) {
          throw Exception('API not available');
        }

        await _clearBackendProgressRecord(ref: ref, progressEdit: progressEdit, libraryItemId: item.id);
        return;
      }

      await _deleteMediaProgressRecord(ref: ref, api: api, libraryItemId: item.id);
    },
    successMessage: context.l10n.statusNamedProgressCleared(item.title),
    errorFallback: context.l10n.errorClearNamedProgressFailed(item.title),
  );
}

BackendProgressEditService? _backendProgressEdit(WidgetRef ref) {
  final backend = ref.read(activeBackendProvider);
  if (backend == null || !backend.capabilities.playback.supportsProgressEdit) {
    return null;
  }

  return backend.progressEdit;
}

Future<void> _clearBackendProgressRecord({
  required WidgetRef ref,
  required BackendProgressEditService progressEdit,
  required String libraryItemId,
  String? episodeId,
}) async {
  final notifier = ref.read(mediaProgressProvider.notifier);
  try {
    await progressEdit.deleteProgress(itemId: libraryItemId, episodeId: episodeId);
    final userId = ref.read(currentUserProvider).value?.id;
    if (userId != null) {
      await notifier.removeProgressRecordLocally(libraryItemId, episodeId: episodeId, userId: userId);
    }
  } on UnsupportedError {
    await progressEdit.editProgress(itemId: libraryItemId, episodeId: episodeId, positionSeconds: 0, isFinished: false);
    await notifier.fetchOrRefreshIndividualProgress(libraryItemId, episodeId: episodeId);
  }
}

Future<void> _deleteMediaProgressRecord({
  required WidgetRef ref,
  required ABSApi api,
  required String libraryItemId,
  String? episodeId,
}) async {
  final progressKey = mediaProgressKey(libraryItemId, episodeId);
  final notifier = ref.read(mediaProgressProvider.notifier);
  var progress = notifier.progressForKey(progressKey);
  progress ??= await notifier.fetchOrRefreshIndividualProgress(libraryItemId, episodeId: episodeId);
  if (progress == null) {
    return;
  }

  if (api.user?.id != progress.userId) {
    throw Exception('The active user changed before progress could be cleared.');
  }

  final deleted = await api.getMeApi().deleteMediaProgress(progress.id);
  if (!deleted) {
    throw Exception('The server did not delete the progress record.');
  }

  await notifier.removeProgressRecordLocally(libraryItemId, episodeId: episodeId, userId: progress.userId);
}

Future<void> markLibraryItemAsFinished({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
}) async {
  return _setLibraryItemFinishedState(context: context, ref: ref, item: item, isFinished: true);
}

Future<void> markLibraryItemAsUnfinished({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
}) async {
  return _setLibraryItemFinishedState(context: context, ref: ref, item: item, isFinished: false);
}

Future<void> setLibraryItemProgress({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
  required Episode? episode,
  required double progress,
  required double durationSeconds,
  required DateTime startedDate,
  required DateTime? finishedDate,
}) async {
  if (durationSeconds <= 0) {
    return;
  }

  final boundedProgress = progress.clamp(0.0, 1.0).toDouble();
  final currentTime = durationSeconds * boundedProgress;
  final isFinished = boundedProgress >= 1.0;
  final selectedFinishedDate = isFinished ? finishedDate ?? startedDate : null;
  final startedAt = _calendarDateTimestamp(startedDate);
  final finishedAt = selectedFinishedDate == null ? null : _calendarDateTimestamp(selectedFinishedDate);

  await runManagedListMutation(
    context: context,
    action: () async {
      final api = ref.read(absApiProvider);
      if (api == null) {
        final progressEdit = _backendProgressEdit(ref);
        if (progressEdit == null) {
          throw Exception('API not available');
        }

        await progressEdit.editProgress(
          itemId: item.id,
          episodeId: episode?.id,
          positionSeconds: currentTime,
          durationSeconds: durationSeconds,
          isFinished: isFinished,
        );
        await ref
            .read(mediaProgressProvider.notifier)
            .fetchOrRefreshIndividualProgress(item.id, episodeId: episode?.id);
        return;
      }

      final progressNotifier = ref.read(mediaProgressProvider.notifier);
      final progressKey = mediaProgressKey(item.id, episode?.id);
      var existingProgress = progressNotifier.progressForKey(progressKey);
      existingProgress ??= await progressNotifier.fetchOrRefreshIndividualProgress(item.id, episodeId: episode?.id);
      final existingFinishedAt = existingProgress?.finishedAt;
      final didChangeStartedDate =
          existingProgress != null && !_hasSameCalendarDate(existingProgress.startedAt, startedDate);
      final didChangeFinishedDate =
          existingProgress != null &&
          isFinished &&
          selectedFinishedDate != null &&
          (existingFinishedAt == null || !_hasSameCalendarDate(existingFinishedAt, selectedFinishedDate));
      final shouldReplaceProgress = didChangeStartedDate || didChangeFinishedDate;

      if (shouldReplaceProgress) {
        await _deleteMediaProgressRecord(ref: ref, api: api, libraryItemId: item.id, episodeId: episode?.id);
      }

      final updatePayload = existingProgress == null || shouldReplaceProgress
          ? _newProgressPayload(
              durationSeconds: durationSeconds,
              currentTime: currentTime,
              progress: boundedProgress,
              isFinished: isFinished,
              startedAt: startedAt,
              finishedAt: finishedAt,
            )
          : buildChangedProgressPayload(
              existingProgress: existingProgress,
              durationSeconds: durationSeconds,
              currentTime: currentTime,
              progress: boundedProgress,
              isFinished: isFinished,
              selectedFinishedDate: selectedFinishedDate,
              finishedAt: finishedAt,
            );

      if (updatePayload.isEmpty) {
        return;
      }

      await api.getMeApi().patchMediaProgress(item.id, episodeId: episode?.id, updatePayload: updatePayload);
      await progressNotifier.fetchOrRefreshIndividualProgress(item.id, episodeId: episode?.id);
    },
    successMessage: context.l10n.statusNamedProgressUpdated(episode?.title ?? item.title),
    errorFallback: context.l10n.errorUpdateProgressFailed,
  );
}

Map<String, dynamic> _newProgressPayload({
  required double durationSeconds,
  required double currentTime,
  required double progress,
  required bool isFinished,
  required int startedAt,
  required int? finishedAt,
}) {
  final payload = <String, dynamic>{
    'duration': durationSeconds,
    'currentTime': currentTime,
    'progress': progress,
    'isFinished': isFinished,
    'createdAt': startedAt,
  };

  if (finishedAt != null) {
    payload['finishedAt'] = finishedAt;
  }

  return payload;
}

@visibleForTesting
Map<String, dynamic> buildChangedProgressPayload({
  required MediaProgress existingProgress,
  required double durationSeconds,
  required double currentTime,
  required double progress,
  required bool isFinished,
  required DateTime? selectedFinishedDate,
  required int? finishedAt,
}) {
  final updatePayload = <String, dynamic>{};

  if (existingProgress.duration != durationSeconds) {
    updatePayload['duration'] = durationSeconds;
  }
  if (existingProgress.currentTime != currentTime) {
    updatePayload['currentTime'] = currentTime;
  }
  if (existingProgress.progress != progress) {
    updatePayload['progress'] = progress;
  }
  if (existingProgress.isFinished != isFinished) {
    updatePayload['isFinished'] = isFinished;
  }

  final existingFinishedAt = existingProgress.finishedAt;
  final finishedDateChanged = existingFinishedAt == null
      ? selectedFinishedDate != null
      : selectedFinishedDate == null || !_hasSameCalendarDate(existingFinishedAt, selectedFinishedDate);
  if (finishedDateChanged) {
    updatePayload['finishedAt'] = finishedAt;
  }

  return updatePayload;
}

bool _hasSameCalendarDate(int timestamp, DateTime selectedDate) {
  final existingDate = DateTime.fromMillisecondsSinceEpoch(timestamp);
  return existingDate.year == selectedDate.year &&
      existingDate.month == selectedDate.month &&
      existingDate.day == selectedDate.day;
}

int _calendarDateTimestamp(DateTime date) {
  return DateTime(date.year, date.month, date.day).millisecondsSinceEpoch;
}

Future<void> _setPodcastEpisodeFinishedState({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
  required Episode episode,
  required bool isFinished,
}) async {
  if (!supportsPodcastEpisodeFinishedProgressUpdates(item)) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.l10n.errorProgressUpdatesPodcastEpisodesOnly)));
    return;
  }

  final rawTitle = episode.title?.trim();
  final episodeTitle = (rawTitle == null || rawTitle.isEmpty) ? context.l10n.headingEpisode : rawTitle;

  if (isFinished) {
    await markMediaAsFinished(
      context: context,
      ref: ref,
      libraryItemId: item.id,
      episodeId: episode.id,
      title: episodeTitle,
    );
    return;
  }

  await runManagedListMutation(
    context: context,
    action: () async {
      final api = ref.read(absApiProvider);
      if (api == null) {
        final progressEdit = _backendProgressEdit(ref);
        if (progressEdit == null) {
          throw Exception('API not available');
        }

        await _clearBackendProgressRecord(
          ref: ref,
          progressEdit: progressEdit,
          libraryItemId: item.id,
          episodeId: episode.id,
        );
        return;
      }

      await _deleteMediaProgressRecord(ref: ref, api: api, libraryItemId: item.id, episodeId: episode.id);
    },
    successMessage: context.l10n.statusNamedProgressCleared(episodeTitle),
    errorFallback: context.l10n.errorClearNamedProgressFailed(episodeTitle),
  );
}

Future<void> markPodcastEpisodeAsFinished({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
  required Episode episode,
}) async {
  return _setPodcastEpisodeFinishedState(context: context, ref: ref, item: item, episode: episode, isFinished: true);
}

Future<void> markPodcastEpisodeAsUnfinished({
  required BuildContext context,
  required WidgetRef ref,
  required LibraryItem item,
  required Episode episode,
}) async {
  return _setPodcastEpisodeFinishedState(context: context, ref: ref, item: item, episode: episode, isFinished: false);
}

Future<void> _setLibraryItemsFinishedState({
  required BuildContext context,
  required WidgetRef ref,
  required List<LibraryItem> items,
  required bool isFinished,
  VoidCallback? onSuccess,
}) async {
  final selectedItems = <String, LibraryItem>{
    for (final item in items)
      if (isBulkSelectableLibraryItem(item)) libraryItemSelectionKey(item): item,
  };

  if (selectedItems.isEmpty) {
    return;
  }

  await runManagedListMutation(
    context: context,
    action: () async {
      final api = ref.read(absApiProvider);
      if (api == null) {
        final progressEdit = _backendProgressEdit(ref);
        if (progressEdit == null) {
          throw Exception('API not available');
        }

        for (final item in selectedItems.values) {
          await progressEdit.editProgress(
            itemId: item.id,
            episodeId: selectablePodcastEpisode(item)?.id,
            positionSeconds: isFinished ? null : 0,
            isFinished: isFinished,
          );
        }
        await ref.read(mediaProgressProvider.notifier).refreshAllProgress(clearBefore: false);
        return;
      }

      final payloads = selectedItems.values
          .map(
            (item) => <String, dynamic>{
              'libraryItemId': item.id,
              if (selectablePodcastEpisode(item) != null) 'episodeId': selectablePodcastEpisode(item)!.id,
              'isFinished': isFinished,
            },
          )
          .toList(growable: false);

      await api.getMeApi().batchUpdateMediaProgress(payloads);
      await ref.read(mediaProgressProvider.notifier).refreshAllProgress(clearBefore: false);
    },
    successMessage: isFinished
        ? context.l10n.statusSelectedItemsMarkedFinished(selectedItems.length)
        : context.l10n.statusSelectedItemsMarkedUnfinished(selectedItems.length),
    errorFallback: isFinished
        ? context.l10n.errorMarkSelectedItemsFinishedFailed
        : context.l10n.errorMarkSelectedItemsUnfinishedFailed,
    onSuccess: onSuccess,
  );
}

Future<void> markLibraryItemsAsFinished({
  required BuildContext context,
  required WidgetRef ref,
  required List<LibraryItem> items,
  VoidCallback? onSuccess,
}) async {
  return _setLibraryItemsFinishedState(
    context: context,
    ref: ref,
    items: items,
    isFinished: true,
    onSuccess: onSuccess,
  );
}

Future<void> markLibraryItemsAsUnfinished({
  required BuildContext context,
  required WidgetRef ref,
  required List<LibraryItem> items,
  VoidCallback? onSuccess,
}) async {
  return _setLibraryItemsFinishedState(
    context: context,
    ref: ref,
    items: items,
    isFinished: false,
    onSuccess: onSuccess,
  );
}
