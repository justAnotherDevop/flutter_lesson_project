import 'package:lesson_project/data/clent/dio_client.dart';
import 'package:lesson_project/domain/models/book_domain.dart';
import 'package:lesson_project/domain/repository/books_repository.dart';

import '../domain/mapper.dart';
import 'models/books_result.dart';

class BooksRepositoryImpl implements BooksRepository {

  final dio = DioClient.instance(baseUrl: 'https://gutendex.com');

  @override
  Future<List<BookDomain>> getBooks() async {
    try {
      print("Lesson - Inside repository");

      final booksResponse = await dio.get('/books');

      if (booksResponse.statusCode == 200) {
        final result = BooksResult.fromJson(booksResponse.data);
        return BooksMapper.toDomain(result);
      } else {
        throw Exception("Failed to load books: ${booksResponse.statusCode}");
      }
    } catch (exception, trace) {
      throw Exception("Failed to load books: $exception, $trace");
    }
  }
}
