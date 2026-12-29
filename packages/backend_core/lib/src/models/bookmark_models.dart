import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmark_models.freezed.dart';
part 'bookmark_models.g.dart';

const List<String> kDefaultBookmarkLabels = <String>['quote', 'favourite', 'relisten', 'funny', 'question'];

@freezed
abstract class MediaBookmark with _$MediaBookmark {
  const factory MediaBookmark({
    String? id,
    required String itemId,
    required double timeSeconds,
    required String title,
    String? label,
    String? clientId,
    int? createdAtEpochMs,
    @Default(true) bool supportsLabels,
    @Default(true) bool supportsOfflineMutations,
  }) = _MediaBookmark;

  factory MediaBookmark.fromJson(Map<String, dynamic> json) => _$MediaBookmarkFromJson(json);
}
