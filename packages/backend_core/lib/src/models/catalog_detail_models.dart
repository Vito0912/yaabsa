import 'package:backend_core/src/models/media_item.dart';
import 'package:backend_core/src/models/query_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_detail_models.freezed.dart';
part 'catalog_detail_models.g.dart';

@freezed
abstract class CatalogSeriesGroup with _$CatalogSeriesGroup {
  const factory CatalogSeriesGroup({
    required String id,
    required String name,
    @Default(<MediaItem>[]) List<MediaItem> items,
  }) = _CatalogSeriesGroup;

  factory CatalogSeriesGroup.fromJson(Map<String, dynamic> json) => _$CatalogSeriesGroupFromJson(json);
}

@freezed
abstract class CatalogEntityDetail with _$CatalogEntityDetail {
  const factory CatalogEntityDetail({
    required CatalogEntitySummary summary,
    @Default(<MediaItem>[]) List<MediaItem> items,
    @Default(<CatalogSeriesGroup>[]) List<CatalogSeriesGroup> seriesGroups,
  }) = _CatalogEntityDetail;

  factory CatalogEntityDetail.fromJson(Map<String, dynamic> json) => _$CatalogEntityDetailFromJson(json);
}
