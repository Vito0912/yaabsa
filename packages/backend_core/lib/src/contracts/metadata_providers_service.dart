import 'package:backend_core/src/models/media_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'metadata_providers_service.freezed.dart';

@freezed
abstract class MetadataProviderConfig with _$MetadataProviderConfig {
  const factory MetadataProviderConfig({
    @Default(false) bool available,
    @Default(<String, String>{}) Map<String, String> thresholds,
  }) = _MetadataProviderConfig;
}

@freezed
abstract class MetadataSearchMatch with _$MetadataSearchMatch {
  const factory MetadataSearchMatch({
    required String provider,
    String? sourceId,
    String? providerLabel,
    String? publisher,
    bool? explicit,
    bool? abridged,
    @Default(<String>[]) List<String> genres,
    @Default(<String>[]) List<String> tags,
    String? isbn,
    String? asin,
    String? publishedYear,
    Duration? runtime,
    String? title,
    String? subtitle,
    String? description,
    String? language,
    String? publicationDate,
    String? releaseDate,
    @Default(<String>[]) List<String> authors,
    @Default(<String>[]) List<String> narrators,
    @Default(<SeriesReference>[]) List<SeriesReference> series,
    String? coverUrl,
  }) = _MetadataSearchMatch;
}

abstract interface class BackendMetadataSearch {
  Future<List<MetadataSearchMatch>> searchMetadata({
    String? itemId,
    String? query,
    String? author,
    String? provider,
    bool podcast = false,
    bool fallbackTitleOnly = false,
  });
}

abstract interface class BackendMetadataProvidersService implements BackendMetadataSearch {
  Future<MetadataProviderConfig> getProvidersConfig();

  Future<void> applyMetadata({
    required String itemId,
    required MetadataSearchMatch match,
    required Set<BookFieldSelection> fields,
  });
}

enum BookFieldSelection {
  title,
  subtitle,
  description,
  language,
  publicationDate,
  releaseDate,
  authors,
  narrators,
  series,
}

abstract interface class BackendMetadataDetails {
  Future<MetadataSearchMatch> loadMatch(MetadataSearchMatch match);
}
