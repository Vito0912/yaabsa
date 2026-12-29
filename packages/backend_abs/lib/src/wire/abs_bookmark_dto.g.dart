// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abs_bookmark_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbsBookmarkDto _$AbsBookmarkDtoFromJson(Map<String, dynamic> json) => _AbsBookmarkDto(
  libraryItemId: jsonStringFromDynamic(json['libraryItemId']),
  title: jsonStringFromDynamic(json['title']),
  time: json['time'] == null ? 0 : jsonDoubleRequiredFromDynamic(json['time']),
  createdAt: jsonIntFromDynamic(json['createdAt']),
);

Map<String, dynamic> _$AbsBookmarkDtoToJson(_AbsBookmarkDto instance) => <String, dynamic>{
  'libraryItemId': instance.libraryItemId,
  'title': instance.title,
  'time': instance.time,
  'createdAt': instance.createdAt,
};

_AbsBookmarksResponseDto _$AbsBookmarksResponseDtoFromJson(Map<String, dynamic> json) => _AbsBookmarksResponseDto(
  bookmarks:
      (json['bookmarks'] as List<dynamic>?)?.map((e) => AbsBookmarkDto.fromJson(e as Map<String, dynamic>)).toList() ??
      const <AbsBookmarkDto>[],
);

Map<String, dynamic> _$AbsBookmarksResponseDtoToJson(_AbsBookmarksResponseDto instance) => <String, dynamic>{
  'bookmarks': instance.bookmarks,
};
