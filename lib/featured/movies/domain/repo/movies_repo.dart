import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';

abstract class MoviesRepo {
  Future<List<MoviesEntity>> getPlayingNow();

  Future<List<MoviesEntity>> getPopularListView();

  Future<List<MoviesEntity>> getTopRatingListView();
}
