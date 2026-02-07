import 'package:dio/dio.dart';
import 'package:my_app/core/network/api_client.dart';
import 'package:my_app/core/network/error/api_error_handler.dart';
import 'package:my_app/modules/base/data/models/book_dto.dart';

class BookRemoteDataSource {
  BookRemoteDataSource(this._client);
  final ApiClient _client;

  Future<List<BookDto>> getBooks() async {
    try {
      final response = await _client.get<Map<String, dynamic>>(
        '/books',
        options: Options(headers: {'Authorization': 'Bearer YOUR_API_KEY'}),
      );
      return BookDto.listFromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioErrorToFailure(e);
    }
  }

  Future<List<BookDto>> searchBooks({
    required String query,
    required int maxResults,
  }) async {
    try {
      final response = await _client.post<Map<String, dynamic>>(
        '/search',
        data: {
          'query': query,
          'maxResults': maxResults,
        },
      );
      return BookDto.listFromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioErrorToFailure(e);
    }
  }
}
