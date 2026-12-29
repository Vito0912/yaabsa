import 'package:backend_abs/src/wire/abs_metadata_search_dto.dart';
import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class AbsMetadataSearch implements BackendMetadataSearch {
  AbsMetadataSearch(this._client);
  final BackendDioClient _client;

  List<String> _names(String? value) {
    final names = <String>[];
    final seen = <String>{};
    for (final entry in value?.split(',') ?? const <String>[]) {
      final name = entry.trim();
      if (name.isNotEmpty && seen.add(name.toLowerCase())) {
        names.add(name);
      }
    }
    return names;
  }

  @override
  Future<List<MetadataSearchMatch>> searchMetadata({
    String? itemId,
    String? query,
    String? author,
    String? provider,
    bool podcast = false,
    bool fallbackTitleOnly = false,
  }) async {
    final title = query?.trim() ?? '';
    if (title.isEmpty) {
      return const [];
    }
    final results = await _client.requestObjectList<AbsMetadataSearchDto>(
      podcast ? '/api/search/podcasts' : '/api/search/books',
      method: 'GET',
      noCache: true,
      queryParameters: podcast
          ? {'term': title}
          : {
              'title': title,
              if (author?.trim().isNotEmpty == true) 'author': author!.trim(),
              if (provider?.trim().isNotEmpty == true) 'provider': provider!.trim(),
              if (fallbackTitleOnly) 'fallbackTitleOnly': '1',
              'id': ?itemId,
            },
      fromJson: AbsMetadataSearchDto.fromJson,
    );
    return List.unmodifiable([
      for (final dto in results)
        MetadataSearchMatch(
          provider: provider ?? '',
          title: dto.title,
          subtitle: dto.subtitle,
          authors: _names(podcast ? dto.artistName : dto.author),
          narrators: _names(dto.narrator),
          description: dto.description,
          publisher: dto.publisher,
          publishedYear: dto.publishedYear,
          language: dto.language,
          coverUrl: dto.cover,
          isbn: dto.isbn,
          asin: dto.asin,
          explicit: dto.explicit,
          abridged: dto.abridged,
          genres: dto.genres,
          tags: dto.tags,
          series: [for (final entry in dto.series) SeriesReference(name: entry.series, sequence: entry.sequence)],
          runtime: dto.duration == null ? null : Duration(seconds: (dto.duration! * 60).round()),
        ),
    ]);
  }
}
