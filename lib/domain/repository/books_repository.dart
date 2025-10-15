import '../models/book_domain.dart';

abstract interface class BooksRepository {
  Future<List<BookDomain>> getBooks();
}