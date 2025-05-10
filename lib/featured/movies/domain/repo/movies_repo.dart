import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_detail_entity.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';

abstract class MoviesRepo {
  Future<Either<Failure, List<MoviesEntity>>> getPlayingNow();

  Future<Either<Failure, List<MoviesEntity>>> getPopularListView();

  Future<Either<Failure, List<MoviesEntity>>> getTopRatingListView();

  Future<Either<Failure, List<MoviesDetailEntity>>> getMovieDedails();
}
