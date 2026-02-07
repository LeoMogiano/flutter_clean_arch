import 'package:my_app/modules/base/domain/entity/book.dart';
import 'package:my_app/modules/base/domain/repositories/book_repository.dart';

class GetBooksUseCase {
  GetBooksUseCase(this.repository);
  final BookRepository repository;

  Future<List<Book>> run() async {
    final books = await repository.getBooks();

    final validBooks = books.where((b) => b.title.isNotEmpty && b.authors.isNotEmpty).toList();

    return validBooks;
  }
}
