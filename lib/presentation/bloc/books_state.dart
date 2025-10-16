part of 'books_cubit.dart';

enum Status { initial, loading, success, failure }

class BooksState extends Equatable {
  const BooksState({this.books = const [], required this.status});

  final List<BookDomain> books;
  final Status status;

  @override
  List<Object> get props => [books, status];

  BooksState copyWith({
    List<BookDomain>? books,
    Status? status,
  }) {
    return BooksState(
      books: books ?? this.books,
      status: status ?? this.status,
    );
  }
}
