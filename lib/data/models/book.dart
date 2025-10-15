import 'package:json_annotation/json_annotation.dart';

part 'book.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class Book {
  final int id;
  final String title;
  final List<String> subjects;
  final List<String> bookshelves;
  final List<String> languages;
  final bool? copyright;

  final String mediaType;

  final int downloadCount;

  Book({
    required this.id,
    required this.title,
    required this.subjects,
    required this.bookshelves,
    required this.languages,
    this.copyright,
    required this.mediaType,
    required this.downloadCount,
  });

  factory Book.fromJson(Map<String, dynamic> json) =>
      _$BookFromJson(json);

  Map<String, dynamic> toJson() => _$BookToJson(this);
}
