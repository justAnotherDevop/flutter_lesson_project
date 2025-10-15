import 'package:json_annotation/json_annotation.dart';
import 'package:lesson_project/domain/models/book_domain.dart';

import 'book.dart';

part 'books_result.g.dart';

@JsonSerializable()
class BooksResult {
  final int count;
  final String? next;
  final String? previous;
  final List<Book> results;

  BooksResult({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory BooksResult.fromJson(Map<String, dynamic> json) =>
      _$BooksResultFromJson(json);

  Map<String, dynamic> toJson() => _$BooksResultToJson(this);
}
