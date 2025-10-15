import 'package:lesson_project/data/models/books_result.dart';

import 'models/book_domain.dart';

class BooksMapper {

  static List<BookDomain> toDomain(BooksResult bookResult) {
    return bookResult.results.map((book) {
      return BookDomain(
          title: book.title,
          subjects: book.subjects,
          copyright: book.copyright,
          downloadCount: book.downloadCount
      );
    }).toList();
  }
}