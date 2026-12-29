import 'package:backend_http/backend_http.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'storyteller_backup_dto.freezed.dart';
part 'storyteller_backup_dto.g.dart';

@freezed
abstract class StorytellerBackupDto with _$StorytellerBackupDto {
  const factory StorytellerBackupDto({
    @JsonKey(fromJson: jsonNonEmptyString) String? name,
    @JsonKey(fromJson: jsonIntFromDynamic) int? size,
    @JsonKey(fromJson: jsonNonEmptyString) String? createdAt,
  }) = _StorytellerBackupDto;

  factory StorytellerBackupDto.fromJson(Map<String, dynamic> json) => _$StorytellerBackupDtoFromJson(json);
}

@freezed
abstract class StorytellerBackupsDto with _$StorytellerBackupsDto {
  const factory StorytellerBackupsDto({@Default(<StorytellerBackupDto>[]) List<StorytellerBackupDto> backups}) =
      _StorytellerBackupsDto;

  factory StorytellerBackupsDto.fromJson(Map<String, dynamic> json) => _$StorytellerBackupsDtoFromJson(json);
}
