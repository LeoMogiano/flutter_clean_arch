import 'package:my_app/modules/base/domain/entity/book.dart';

abstract class BookRepository {
  Future<List<Book>> getBooks();
  Future<List<Book>> searchBooks({
    required String query,
    required int maxResults,
  });
}
