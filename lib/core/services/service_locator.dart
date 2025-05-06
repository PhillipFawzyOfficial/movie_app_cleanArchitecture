import 'package:get_it/get_it.dart';
import 'package:movie_app/featured/movies/data/data_source/movies_remote_data_source.dart';
import 'package:movie_app/featured/movies/data/repo/movies_repo_impl.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_playing_now_use_case.dart';

final getIt = GetIt.instance;

class ServiceLocator {
  void init() {
    //* Use Case
    getIt.registerLazySingleton(
      () => GetPlayingNowUseCase(moviesRepo: getIt<MoviesRepoImpl>()),
    );

    //* Repo
    getIt.registerLazySingleton<MoviesRepoImpl>(
      () => MoviesRepoImpl(
        moviesRemoteDataSource: getIt<MoviesRemoteDataSource>(),
      ),
    );

    //* Data Source
    getIt.registerLazySingleton<MoviesRemoteDataSource>(
      () => MoviesRemoteDataSourceImpl(),
    );
  }
}
