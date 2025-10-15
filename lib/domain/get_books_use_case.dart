import 'package:lesson_project/data/books_repository_impl.dart';
import 'package:lesson_project/domain/models/book_domain.dart';
import 'package:lesson_project/domain/repository/books_repository.dart';

class GetBooksUseCase {

  final BooksRepository _repository = BooksRepositoryImpl(); // Needs to be injected

  Future<List<BookDomain>> execute() async {
    final books = _repository.getBooks();
    print("Lesson - Inside domain - $books");
    return books;
  }
}