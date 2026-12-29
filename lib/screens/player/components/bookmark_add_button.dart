import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yaabsa/backend/backend_providers.dart';
import 'package:yaabsa/provider/player/user_bookmarks_provider.dart';
import 'package:yaabsa/screens/player/components/bookmark_title_dialog.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/extensions.dart';
import 'package:yaabsa/util/globals.dart';
import 'package:yaabsa/util/l10n.dart';

class BookmarkAddButton extends ConsumerStatefulWidget {
  const BookmarkAddButton({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<BookmarkAddButton> createState() => _BookmarkAddButtonState();
}

class _BookmarkAddButtonState extends ConsumerState<BookmarkAddButton> {
  bool _isCreating = false;

  Future<void> _addBookmark() async {
    if (_isCreating) {
      return;
    }

    final position = audioHandler.position;
    final bookmarkTime = position.inSeconds;
    if (bookmarkTime <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.errorBookmarkPlaybackRequired)));
      return;
    }

    final showLabelPicker = ref.read(effectiveCapabilitiesProvider).backend.playback.supportsBookmarkLabels;
    final result = await BookmarkTitleDialog.show(
      context,
      bookmarkTime: Duration(seconds: bookmarkTime),
      showLabelPicker: showLabelPicker,
    );
    if (!mounted || result == null) {
      return;
    }

    setState(() {
      _isCreating = true;
    });
    final messenger = ScaffoldMessenger.of(context);
    final exactSeconds = position.inMilliseconds / 1000.0;

    try {
      final bookmark = await ref
          .read(userBookmarksProvider.notifier)
          .createBookmark(itemId: widget.itemId, timeSeconds: exactSeconds, title: result.title, label: result.label);
      if (!mounted) {
        return;
      }

      messenger.showSnackBar(
        SnackBar(
          content: Text(
            bookmark == null
                ? context.l10n.errorBookmarkCreateFailed
                : context.l10n.statusBookmarkAddedAt(Duration(seconds: bookmarkTime).toHhMmString()),
          ),
        ),
      );
    } catch (_) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(context.l10n.errorBookmarkCreateFailed)));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCreating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Duration>(
      stream: audioHandler.positionStream,
      initialData: audioHandler.position,
      builder: (context, snapshot) {
        final canCreate = !_isCreating && (snapshot.data ?? Duration.zero).inSeconds > 0;
        return FilledButton.icon(
          onPressed: canCreate ? _addBookmark : null,
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            visualDensity: VisualDensity.compact,
          ),
          icon: _isCreating
              ? const SizedBox.square(dimension: 18, child: YaabsaCircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.add_rounded),
          label: Text(_isCreating ? context.l10n.statusAddingBookmark : context.l10n.actionAddBookmark),
        );
      },
    );
  }
}
