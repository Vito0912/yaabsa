import 'package:flutter_test/flutter_test.dart';
import 'package:backend_abs/api/library_items/library_item.dart';
import 'package:yaabsa/provider/library/pinned_shelf_provider.dart';
import 'package:yaabsa/ui/previews/preview_fixtures.dart';

void main() {
  test('partial batches preserve cached episodes and only request incomplete shows again', () {
    final item = previewPodcastLibraryItem();
    final episodes = previewPodcastEpisodes();
    final cached = item.copyWith(
      media: item.media!.copyWith(podcastMedia: item.media!.podcastMedia!.copyWith(episodes: episodes)),
    );
    final items = <String, LibraryItem?>{item.id: cached, 'other': item.copyWith(id: 'other')};
    final updated = episodes.first.copyWith(title: 'New title');
    final incomplete = mergePinnedEpisodes(items, {
      item.id: {episodes.first.id, episodes.last.id},
      'other': {episodes.last.id},
    }, [updated, episodes.last.copyWith(libraryItemId: 'other')]);

    expect(incomplete, {item.id});
    expect(items[item.id]!.media!.podcastMedia!.episodes, [updated, ...episodes.skip(1)]);
    expect(items['other']!.media!.podcastMedia!.episodes!.single.libraryItemId, 'other');
  });
}
