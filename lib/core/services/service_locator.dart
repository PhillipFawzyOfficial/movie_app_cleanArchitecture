import 'package:get_it/get_it.dart';
import 'package:movie_app/featured/movies/data/data_source/movies_remote_data_source.dart';
import 'package:movie_app/featured/movies/data/repo/movies_repo_impl.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_movie_details_use_case.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_playing_now_use_case.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_popular_list_view_use_case.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_recammendation_use_case.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_top_rating_list_view_use_case.dart';

final sl = GetIt.instance;

class ServiceLocator {
  void init() {
    //* Use Case
    sl.registerLazySingleton(
      () => GetPlayingNowUseCase(moviesRepo: sl<MoviesRepoImpl>()),
    );
    sl.registerLazySingleton(
      () => GetPopularListViewUseCase(moviesRepo: sl<MoviesRepoImpl>()),
    );
    sl.registerLazySingleton(
      () => GetTopRatingListViewUseCase(moviesRepo: sl<MoviesRepoImpl>()),
    );
    sl.registerLazySingleton(
      () => GetMovieDetailsUseCase(moviesRepo: sl<MoviesRepoImpl>()),
    );
    sl.registerLazySingleton(
      () => GetRecammendationUseCase(moviesRepo: sl<MoviesRepoImpl>()),
    );

    //* Repo
    sl.registerLazySingleton<MoviesRepoImpl>(
      () =>
          MoviesRepoImpl(moviesRemoteDataSource: sl<MoviesRemoteDataSource>()),
    );

    //* Data Source
    sl.registerLazySingleton<MoviesRemoteDataSource>(
      () => MoviesRemoteDataSourceImpl(),
    );
  }
}
