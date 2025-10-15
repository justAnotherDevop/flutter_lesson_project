// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Book _$BookFromJson(Map<String, dynamic> json) => Book(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  subjects: (json['subjects'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  bookshelves: (json['bookshelves'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  languages: (json['languages'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  copyright: json['copyright'] as bool?,
  mediaType: json['media_type'] as String,
  downloadCount: (json['download_count'] as num).toInt(),
);

Map<String, dynamic> _$BookToJson(Book instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subjects': instance.subjects,
  'bookshelves': instance.bookshelves,
  'languages': instance.languages,
  'copyright': instance.copyright,
  'media_type': instance.mediaType,
  'download_count': instance.downloadCount,
};
