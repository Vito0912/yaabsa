import 'package:freezed_annotation/freezed_annotation.dart';

part 'cover_asset.freezed.dart';
part 'cover_asset.g.dart';

enum CoverResizeStrategy { none, queryWidthHeight }

@freezed
abstract class CoverAsset with _$CoverAsset {
  const CoverAsset._();

  const factory CoverAsset({
    required String uri,
    @Default(<String, String>{}) Map<String, String> headers,
    @Default(CoverResizeStrategy.none) CoverResizeStrategy resizeStrategy,
    String? cacheKey,
  }) = _CoverAsset;

  factory CoverAsset.fromJson(Map<String, dynamic> json) => _$CoverAssetFromJson(json);

  Uri? resolvedUri({int? width, int? height, bool raw = false}) {
    final parsed = Uri.tryParse(uri);
    if (parsed == null) {
      return null;
    }

    if (resizeStrategy != CoverResizeStrategy.queryWidthHeight) {
      return parsed;
    }

    final params = <String, String>{...parsed.queryParameters};
    if (raw) {
      params.remove('width');
      params.remove('height');
      params['raw'] = '1';
      return parsed.replace(queryParameters: params);
    }

    if (width != null && width > 0) {
      params['width'] = '$width';
    }

    if (height != null && height > 0) {
      params['height'] = '$height';
    }

    if (params.isEmpty) {
      return parsed;
    }

    return parsed.replace(queryParameters: params);
  }
}
