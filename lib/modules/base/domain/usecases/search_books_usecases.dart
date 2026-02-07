import 'package:my_app/modules/base/domain/entity/book.dart';
import 'package:my_app/modules/base/domain/repositories/book_repository.dart';

class SearchBooksUseCase {
  SearchBooksUseCase(this.repository);
  final BookRepository repository;

  Future<List<Book>> run(SearchBooksParams params) async {
    final books = await repository.searchBooks(
      query: params.query,
      maxResults: params.maxResults ?? 10, 
    );

    final validBooks = books.where((b) => b.title.isNotEmpty && b.authors.isNotEmpty).toList();

    return validBooks;
  }
}

class SearchBooksParams {
  SearchBooksParams({
    required this.query, 
    this.maxResults = 10,
  });

  final String query;
  final int? maxResults;
}
