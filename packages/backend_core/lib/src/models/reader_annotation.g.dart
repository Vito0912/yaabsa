// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reader_annotation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReaderAnnotation _$ReaderAnnotationFromJson(Map<String, dynamic> json) => _ReaderAnnotation(
  cfi: json['cfi'] as String,
  text: json['text'] as String?,
  color: json['color'] as String?,
  opacity: (json['opacity'] as num?)?.toDouble(),
  thickness: (json['thickness'] as num?)?.toDouble(),
  type: $enumDecodeNullable(_$ReaderAnnotationTypeEnumMap, json['type']),
);

Map<String, dynamic> _$ReaderAnnotationToJson(_ReaderAnnotation instance) => <String, dynamic>{
  'cfi': instance.cfi,
  'text': instance.text,
  'color': instance.color,
  'opacity': instance.opacity,
  'thickness': instance.thickness,
  'type': _$ReaderAnnotationTypeEnumMap[instance.type],
};

const _$ReaderAnnotationTypeEnumMap = {
  ReaderAnnotationType.highlight: 'highlight',
  ReaderAnnotationType.underline: 'underline',
  ReaderAnnotationType.bookmark: 'bookmark',
};
