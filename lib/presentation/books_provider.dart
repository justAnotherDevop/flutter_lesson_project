import 'package:flutter/cupertino.dart';
import 'package:lesson_project/domain/get_books_use_case.dart';
import 'package:lesson_project/domain/models/book_domain.dart';

class BooksProvider with ChangeNotifier {

  final GetBooksUseCase _getBooksUseCase = GetBooksUseCase();

  final List<BookDomain> _books = [];
  List<BookDomain> get books => _books;

  Future<void> getBooks() async {
    final books = await _getBooksUseCase.execute();
    _books.addAll(books);

    print("Books result $books");
    notifyListeners();
  }
}