import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

import '../../domain/get_books_use_case.dart';
import '../../domain/models/book_domain.dart';

part 'books_state.dart';

class BooksCubit extends Cubit<BooksState> {
  final _getBooksUseCase = GetBooksUseCase();

  BooksCubit() : super(const BooksState(status: Status.initial));

  Future<void> getBooks() async {
    emit(BooksState(status: Status.loading));
    try {
      final books = await _getBooksUseCase.execute();
      emit(BooksState(status: Status.success).copyWith(
          books: books
      ));
      if (kDebugMode) {
        print("Books = $books");
      }
    } catch(exception, trace) {
      emit(BooksState(status: Status.failure));
      if (kDebugMode) {
        print("Error occurred while loading books: $exception, $trace");
      }
    }
  }
}
