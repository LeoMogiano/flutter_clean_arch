import 'package:my_app/core/network/api_client.dart';
import 'package:my_app/modules/base/data/models/book_dto.dart';

class BookRemoteDataSource {
  BookRemoteDataSource(this._client);
  final ApiClient _client;

  Future<List<BookDto>> getBooks() async {
    final response = await _client.get<Map<String, dynamic>>(
      '/books',
      headers: {'Authorization': 'Bearer YOUR_API_KEY'},
    );
    if (response.data?.isEmpty ?? true) return [];
    return BookDto.listFromJson(response.data!);
  }

  Future<List<BookDto>> searchBooks({
    required String query,
    required int maxResults,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      '/search',
      body: {
        'query': query,
        'maxResults': maxResults,
      },
    );
    if (response.data?.isEmpty ?? true) return [];
    return BookDto.listFromJson(response.data!);
  }
}
