import 'package:get_it/get_it.dart';
import 'package:my_app/app/injection.dart';
import 'package:my_app/core/network/api_client.dart';
import 'package:my_app/modules/base/application/bloc/home_bloc.dart';
import 'package:my_app/modules/base/data/datasources/remote/book_remote.dart';
import 'package:my_app/modules/base/data/repositories/book_repository_impl.dart';
import 'package:my_app/modules/base/domain/repositories/book_repository.dart';
import 'package:my_app/modules/base/domain/usecases/get_books_usecases.dart';
import 'package:my_app/modules/base/domain/usecases/search_books_usecases.dart';

class BaseModule {
  static void registerDependencies(GetIt di) {

    //  Data sources
    di..registerLazySingleton<BookRemoteDataSource>(
      () => BookRemoteDataSource(sl<ApiClient>(instanceName: 'books'))
    )

    // Use cases
    ..registerFactory(() => GetBooksUseCase(sl()))
    ..registerFactory(() => SearchBooksUseCase(sl()))
    
    // Repositories
    ..registerLazySingleton<BookRepository>(
      () => BookRepositoryImpl(sl())
    )
    
    //Blocs
    ..registerFactory(() => HomeBloc(
      sl<GetBooksUseCase>(),
      sl<SearchBooksUseCase>(),
    ));
  }
}
