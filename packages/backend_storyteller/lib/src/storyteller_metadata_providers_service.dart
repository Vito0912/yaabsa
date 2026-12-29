import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';
import 'package:backend_storyteller/src/wire/storyteller_metadata_providers_dto.dart';

class StorytellerMetadataProvidersService implements BackendMetadataProvidersService, BackendMetadataDetails {
  StorytellerMetadataProvidersService({required this._client, required this._onUpdated});

  final BackendDioClient _client;
  final void Function() _onUpdated;

  @override
  Future<MetadataProviderConfig> getProvidersConfig() async {
    final dto = await _client.requestObject<StorytellerMetadataProvidersConfigDto>(
      '/api/v2/metadata/providers',
      method: 'GET',
      noCache: true,
      fromJson: StorytellerMetadataProvidersConfigDto.fromJson,
    );

    return MetadataProviderConfig(available: dto.available, thresholds: dto.thresholds);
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
    final results = await _client.requestObjectList<StorytellerMetadataMatchDto>(
      '/api/v2/metadata',
      method: 'GET',
      queryParameters: {'title': ?query, 'author': ?author},
      fromJson: StorytellerMetadataMatchDto.fromJson,
      noCache: true,
    );

    return List.unmodifiable([
      for (final dto in results)
        MetadataSearchMatch(
          provider: dto.provider,
          sourceId: dto.id,
          title: dto.title,
          subtitle: dto.subtitle,
          releaseDate: dto.releaseDate,
          authors: dto.authors,
          narrators: dto.narrators,
          series: [if (dto.seriesName != null) SeriesReference(name: dto.seriesName!)],
          coverUrl: dto.imageUrl,
        ),
    ]);
  }

  @override
  Future<MetadataSearchMatch> loadMatch(MetadataSearchMatch match) async {
    final dto = await _client.requestObject<StorytellerMetadataCandidateDto>(
      '/api/v2/metadata/book',
      method: 'GET',
      queryParameters: {'provider': match.provider, 'id': match.sourceId},
      fromJson: StorytellerMetadataCandidateDto.fromJson,
      noCache: true,
    );

    return match.copyWith(
      title: dto.title,
      subtitle: dto.subtitle,
      description: dto.description,
      language: dto.language,
      releaseDate: dto.releaseDate,
      authors: dto.authors,
      narrators: dto.narrators,
      series: [for (final entry in dto.series) SeriesReference(name: entry.name)],
      coverUrl: dto.imageUrl,
    );
  }

  @override
  Future<void> applyMetadata({
    required String itemId,
    required MetadataSearchMatch match,
    required Set<BookFieldSelection> fields,
  }) async {
    if (fields.isEmpty || match.sourceId == null) {
      throw const BackendValidationException('Missing selection');
    }

    final values = <String, Object?>{};
    for (final field in fields) {
      values[field.name] = switch (field) {
        BookFieldSelection.title => match.title,
        BookFieldSelection.subtitle => match.subtitle,
        BookFieldSelection.description => match.description,
        BookFieldSelection.language => match.language,
        BookFieldSelection.releaseDate => match.releaseDate,
        BookFieldSelection.publicationDate => match.publicationDate,
        BookFieldSelection.authors => match.authors,
        BookFieldSelection.narrators => match.narrators,
        BookFieldSelection.series => [
          for (final entry in match.series) {'name': entry.name},
        ],
      };
    }

    await _client.request<dynamic>(
      '/api/v2/books/${Uri.encodeComponent(itemId)}/metadata-import',
      method: 'POST',
      data: {
        'fields': values,
        'sources': [
          {'provider': match.provider, 'id': match.sourceId},
        ],
      },
      noCache: true,
    );
    _onUpdated();
  }
}
