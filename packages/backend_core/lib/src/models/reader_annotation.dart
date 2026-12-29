import 'package:freezed_annotation/freezed_annotation.dart';

part 'reader_annotation.freezed.dart';
part 'reader_annotation.g.dart';

enum ReaderAnnotationType {
  @JsonValue('highlight')
  highlight,
  @JsonValue('underline')
  underline,
  @JsonValue('bookmark')
  bookmark,
}

@freezed
abstract class ReaderAnnotation with _$ReaderAnnotation {
  const factory ReaderAnnotation({
    required String cfi,
    String? text,
    String? color,
    double? opacity,
    double? thickness,
    ReaderAnnotationType? type,
  }) = _ReaderAnnotation;

  factory ReaderAnnotation.fromJson(Map<String, dynamic> json) => _$ReaderAnnotationFromJson(json);
}
