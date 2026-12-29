import 'package:freezed_annotation/freezed_annotation.dart';

part 'ebook_models.freezed.dart';
part 'ebook_models.g.dart';

@freezed
abstract class DocumentLocatorLocations with _$DocumentLocatorLocations {
  const factory DocumentLocatorLocations({
    List<String>? fragments,
    double? progression,
    int? position,
    double? totalProgression,
  }) = _DocumentLocatorLocations;

  factory DocumentLocatorLocations.fromJson(Map<String, dynamic> json) => _$DocumentLocatorLocationsFromJson(json);
}

@freezed
abstract class DocumentLocator with _$DocumentLocator {
  const factory DocumentLocator({
    required String href,
    String? type,
    String? title,
    DocumentLocatorLocations? locations,
  }) = _DocumentLocator;

  factory DocumentLocator.fromJson(Map<String, dynamic> json) => _$DocumentLocatorFromJson(json);
}

@freezed
abstract class EbookAsset with _$EbookAsset {
  const factory EbookAsset({
    required String downloadUri,
    @Default(<String, String>{}) Map<String, String> headers,
    required String format,
    int? sizeBytes,
    String? fileId,
    String? etag,
    @Default(false) bool hasMediaOverlays,
  }) = _EbookAsset;

  factory EbookAsset.fromJson(Map<String, dynamic> json) => _$EbookAssetFromJson(json);
}

@freezed
abstract class DocumentReadingProgress with _$DocumentReadingProgress {
  const factory DocumentReadingProgress({
    required String itemId,
    required String location,
    @Default(0) double progress,
    DocumentLocator? locator,
    int? version,
    String? deviceId,
    String? deviceName,
    int? updatedAtEpochMs,
    String? source,
  }) = _DocumentReadingProgress;

  factory DocumentReadingProgress.fromJson(Map<String, dynamic> json) => _$DocumentReadingProgressFromJson(json);
}

@freezed
abstract class EreaderDevice with _$EreaderDevice {
  const factory EreaderDevice({
    required String id,
    required String name,
    required String email,
    @Default(false) bool isDefault,
    String? availability,
  }) = _EreaderDevice;

  factory EreaderDevice.fromJson(Map<String, dynamic> json) => _$EreaderDeviceFromJson(json);
}

@freezed
abstract class EreaderDeliveryResult with _$EreaderDeliveryResult {
  const factory EreaderDeliveryResult({@Default(0) int sentCount, @Default(0) int skippedCount}) =
      _EreaderDeliveryResult;

  factory EreaderDeliveryResult.fromJson(Map<String, dynamic> json) => _$EreaderDeliveryResultFromJson(json);
}

@freezed
abstract class EreaderDeliveryStatus with _$EreaderDeliveryStatus {
  const factory EreaderDeliveryStatus({
    @Default(false) bool isConfigured,
    @Default(<EreaderDevice>[]) List<EreaderDevice> devices,
  }) = _EreaderDeliveryStatus;

  factory EreaderDeliveryStatus.fromJson(Map<String, dynamic> json) => _$EreaderDeliveryStatusFromJson(json);
}

@freezed
abstract class ReadAlongAlignment with _$ReadAlongAlignment {
  const factory ReadAlongAlignment({
    required String state,
    String? reason,
    @Default(<String, Object?>{}) Map<String, Object?> payload,
    String? etag,
  }) = _ReadAlongAlignment;

  factory ReadAlongAlignment.fromJson(Map<String, dynamic> json) => _$ReadAlongAlignmentFromJson(json);
}
