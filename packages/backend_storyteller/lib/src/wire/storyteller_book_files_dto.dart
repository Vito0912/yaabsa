import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_book_files_dto.freezed.dart';
part 'storyteller_book_files_dto.g.dart';

String _parseRequiredFilename(Object? value) {
  final filename = jsonNonEmptyString(value);
  if (filename == null) {
    throw const FormatException('Missing required field "name"');
  }

  return filename;
}

@freezed
abstract class StorytellerTranscodedFileDto with _$StorytellerTranscodedFileDto {
  const factory StorytellerTranscodedFileDto({
    @JsonKey(name: 'name', fromJson: _parseRequiredFilename) required String filename,
    required double? duration,
    required bool present,
  }) = _StorytellerTranscodedFileDto;

  factory StorytellerTranscodedFileDto.fromJson(Map<String, dynamic> json) =>
      _$StorytellerTranscodedFileDtoFromJson(json);
}

enum EpubUpgradeOutcome {
  upgraded,
  @JsonValue('already_epub3')
  alreadyUpgraded,
  error,
}

@freezed
abstract class StorytellerEpubUpgradeDto with _$StorytellerEpubUpgradeDto {
  const factory StorytellerEpubUpgradeDto({EpubUpgradeOutcome? ebook, EpubUpgradeOutcome? readaloud}) =
      _StorytellerEpubUpgradeDto;

  factory StorytellerEpubUpgradeDto.fromJson(Map<String, dynamic> json) => _$StorytellerEpubUpgradeDtoFromJson(json);
}
