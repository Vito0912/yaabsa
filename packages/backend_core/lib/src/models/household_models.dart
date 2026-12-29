import 'package:backend_core/src/models/cover_asset.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'household_models.freezed.dart';
part 'household_models.g.dart';

@freezed
abstract class HouseholdSettings with _$HouseholdSettings {
  const factory HouseholdSettings({@Default(false) bool shareListening}) = _HouseholdSettings;

  factory HouseholdSettings.fromJson(Map<String, dynamic> json) => _$HouseholdSettingsFromJson(json);
}

@freezed
abstract class HouseholdListeningEntry with _$HouseholdListeningEntry {
  const factory HouseholdListeningEntry({
    required String userId,
    required String username,
    String? itemId,
    required String title,
    String? author,
    required String state,
    @Default(0) double positionSeconds,
    double? durationSeconds,
    String? chapterTitle,
    int? chapterIndex,
    int? updatedAtEpochMs,
    CoverAsset? cover,
    @Default(false) bool outsideGrant,
  }) = _HouseholdListeningEntry;

  factory HouseholdListeningEntry.fromJson(Map<String, dynamic> json) => _$HouseholdListeningEntryFromJson(json);
}

@freezed
abstract class HouseholdListeningOverview with _$HouseholdListeningOverview {
  const factory HouseholdListeningOverview({
    @Default(false) bool sharing,
    @Default(<HouseholdListeningEntry>[]) List<HouseholdListeningEntry> entries,
  }) = _HouseholdListeningOverview;

  factory HouseholdListeningOverview.fromJson(Map<String, dynamic> json) => _$HouseholdListeningOverviewFromJson(json);
}

@freezed
abstract class HouseholdMember with _$HouseholdMember {
  const factory HouseholdMember({
    required String id,
    required String name,
    required String kind,
    required String access,
    @Default(false) bool disabled,
    @Default(<String>[]) List<String> sharedCollectionIds,
    int? lastListenedAtEpochMs,
  }) = _HouseholdMember;

  factory HouseholdMember.fromJson(Map<String, dynamic> json) => _$HouseholdMemberFromJson(json);
}

@freezed
abstract class HouseholdMembersOverview with _$HouseholdMembersOverview {
  const factory HouseholdMembersOverview({
    @Default(false) bool allowed,
    String? reason,
    int? maxMembers,
    @Default(<HouseholdMember>[]) List<HouseholdMember> members,
  }) = _HouseholdMembersOverview;

  factory HouseholdMembersOverview.fromJson(Map<String, dynamic> json) => _$HouseholdMembersOverviewFromJson(json);
}
