// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ebook_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DocumentLocatorLocations _$DocumentLocatorLocationsFromJson(Map<String, dynamic> json) => _DocumentLocatorLocations(
  fragments: (json['fragments'] as List<dynamic>?)?.map((e) => e as String).toList(),
  progression: (json['progression'] as num?)?.toDouble(),
  position: (json['position'] as num?)?.toInt(),
  totalProgression: (json['totalProgression'] as num?)?.toDouble(),
);

Map<String, dynamic> _$DocumentLocatorLocationsToJson(_DocumentLocatorLocations instance) => <String, dynamic>{
  'fragments': instance.fragments,
  'progression': instance.progression,
  'position': instance.position,
  'totalProgression': instance.totalProgression,
};

_DocumentLocator _$DocumentLocatorFromJson(Map<String, dynamic> json) => _DocumentLocator(
  href: json['href'] as String,
  type: json['type'] as String?,
  title: json['title'] as String?,
  locations: json['locations'] == null
      ? null
      : DocumentLocatorLocations.fromJson(json['locations'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DocumentLocatorToJson(_DocumentLocator instance) => <String, dynamic>{
  'href': instance.href,
  'type': instance.type,
  'title': instance.title,
  'locations': instance.locations,
};

_EbookAsset _$EbookAssetFromJson(Map<String, dynamic> json) => _EbookAsset(
  downloadUri: json['downloadUri'] as String,
  headers:
      (json['headers'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ?? const <String, String>{},
  format: json['format'] as String,
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
  fileId: json['fileId'] as String?,
  etag: json['etag'] as String?,
  hasMediaOverlays: json['hasMediaOverlays'] as bool? ?? false,
);

Map<String, dynamic> _$EbookAssetToJson(_EbookAsset instance) => <String, dynamic>{
  'downloadUri': instance.downloadUri,
  'headers': instance.headers,
  'format': instance.format,
  'sizeBytes': instance.sizeBytes,
  'fileId': instance.fileId,
  'etag': instance.etag,
  'hasMediaOverlays': instance.hasMediaOverlays,
};

_DocumentReadingProgress _$DocumentReadingProgressFromJson(Map<String, dynamic> json) => _DocumentReadingProgress(
  itemId: json['itemId'] as String,
  location: json['location'] as String,
  progress: (json['progress'] as num?)?.toDouble() ?? 0,
  locator: json['locator'] == null ? null : DocumentLocator.fromJson(json['locator'] as Map<String, dynamic>),
  version: (json['version'] as num?)?.toInt(),
  deviceId: json['deviceId'] as String?,
  deviceName: json['deviceName'] as String?,
  updatedAtEpochMs: (json['updatedAtEpochMs'] as num?)?.toInt(),
  source: json['source'] as String?,
);

Map<String, dynamic> _$DocumentReadingProgressToJson(_DocumentReadingProgress instance) => <String, dynamic>{
  'itemId': instance.itemId,
  'location': instance.location,
  'progress': instance.progress,
  'locator': instance.locator,
  'version': instance.version,
  'deviceId': instance.deviceId,
  'deviceName': instance.deviceName,
  'updatedAtEpochMs': instance.updatedAtEpochMs,
  'source': instance.source,
};

_EreaderDevice _$EreaderDeviceFromJson(Map<String, dynamic> json) => _EreaderDevice(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  isDefault: json['isDefault'] as bool? ?? false,
  availability: json['availability'] as String?,
);

Map<String, dynamic> _$EreaderDeviceToJson(_EreaderDevice instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'isDefault': instance.isDefault,
  'availability': instance.availability,
};

_EreaderDeliveryResult _$EreaderDeliveryResultFromJson(Map<String, dynamic> json) => _EreaderDeliveryResult(
  sentCount: (json['sentCount'] as num?)?.toInt() ?? 0,
  skippedCount: (json['skippedCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$EreaderDeliveryResultToJson(_EreaderDeliveryResult instance) => <String, dynamic>{
  'sentCount': instance.sentCount,
  'skippedCount': instance.skippedCount,
};

_EreaderDeliveryStatus _$EreaderDeliveryStatusFromJson(Map<String, dynamic> json) => _EreaderDeliveryStatus(
  isConfigured: json['isConfigured'] as bool? ?? false,
  devices:
      (json['devices'] as List<dynamic>?)?.map((e) => EreaderDevice.fromJson(e as Map<String, dynamic>)).toList() ??
      const <EreaderDevice>[],
);

Map<String, dynamic> _$EreaderDeliveryStatusToJson(_EreaderDeliveryStatus instance) => <String, dynamic>{
  'isConfigured': instance.isConfigured,
  'devices': instance.devices,
};

_ReadAlongAlignment _$ReadAlongAlignmentFromJson(Map<String, dynamic> json) => _ReadAlongAlignment(
  state: json['state'] as String,
  reason: json['reason'] as String?,
  payload: json['payload'] as Map<String, dynamic>? ?? const <String, Object?>{},
  etag: json['etag'] as String?,
);

Map<String, dynamic> _$ReadAlongAlignmentToJson(_ReadAlongAlignment instance) => <String, dynamic>{
  'state': instance.state,
  'reason': instance.reason,
  'payload': instance.payload,
  'etag': instance.etag,
};
