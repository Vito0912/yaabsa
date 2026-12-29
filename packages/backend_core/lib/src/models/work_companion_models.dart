import 'package:backend_core/src/models/cover_asset.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'work_companion_models.freezed.dart';
part 'work_companion_models.g.dart';

@freezed
abstract class WorkCharacter with _$WorkCharacter {
  const factory WorkCharacter({
    required String id,
    required String name,
    @Default(<String>[]) List<String> aliases,
    String? role,
    int? revealChapter,
    String? description,
  }) = _WorkCharacter;

  factory WorkCharacter.fromJson(Map<String, dynamic> json) => _$WorkCharacterFromJson(json);
}

@freezed
abstract class WorkRecap with _$WorkRecap {
  const factory WorkRecap({required String text, int? throughChapter, String? scope}) = _WorkRecap;

  factory WorkRecap.fromJson(Map<String, dynamic> json) => _$WorkRecapFromJson(json);
}

@freezed
abstract class WorkRecapSummary with _$WorkRecapSummary {
  const factory WorkRecapSummary({String? inShort, String? ending}) = _WorkRecapSummary;

  factory WorkRecapSummary.fromJson(Map<String, dynamic> json) => _$WorkRecapSummaryFromJson(json);
}

@freezed
abstract class AlternateRecording with _$AlternateRecording {
  const factory AlternateRecording({
    required String itemId,
    required String title,
    String? narrator,
    double? durationSeconds,
    CoverAsset? cover,
    bool? isAbridged,
  }) = _AlternateRecording;

  factory AlternateRecording.fromJson(Map<String, dynamic> json) => _$AlternateRecordingFromJson(json);
}

@freezed
abstract class WorkCompanionMetadata with _$WorkCompanionMetadata {
  const factory WorkCompanionMetadata({
    @Default(false) bool matched,
    String? workId,
    String? title,
    String? description,
    CoverAsset? cover,
    String? generatedDescription,
    String? communityDescription,
    String? communityDescriptionLicense,
    @Default(<WorkCharacter>[]) List<WorkCharacter> characters,
    @Default(<WorkRecap>[]) List<WorkRecap> recaps,
    WorkRecapSummary? recapSummary,
    @Default(<WorkCompanionMetadata>[]) List<WorkCompanionMetadata> previousWorks,
    @Default(<AlternateRecording>[]) List<AlternateRecording> alternateRecordings,
    String? sourceUrl,
    String? attributionCredit,
    String? attributionLicense,
    String? attributionLicenseUrl,
    @Default(false) bool generatedCharacters,
    @Default(false) bool generatedRecaps,
    @Default(false) bool generatedRecapSummary,
  }) = _WorkCompanionMetadata;

  factory WorkCompanionMetadata.fromJson(Map<String, dynamic> json) => _$WorkCompanionMetadataFromJson(json);
}
