import 'package:my_app/modules/base/data/datasources/remote/book_remote.dart';
import 'package:my_app/modules/base/data/models/book_dto.dart';
import 'package:my_app/modules/base/domain/entity/book.dart';
import 'package:my_app/modules/base/domain/repositories/book_repository.dart';

class BookRepositoryImpl implements BookRepository {
  BookRepositoryImpl(this.remoteDataSource);
  final BookRemoteDataSource remoteDataSource;

  @override
  Future<List<Book>> getBooks() async {
    final dtos = await remoteDataSource.getBooks();
    return BookDto.listToDomain(dtos);
  }

  @override
  Future<List<Book>> searchBooks({
    required String query,
    required int maxResults,
  }) async {
    final dtos = await remoteDataSource.searchBooks(
      query: query,
      maxResults: maxResults,
    );
    return BookDto.listToDomain(dtos);
  }
}
