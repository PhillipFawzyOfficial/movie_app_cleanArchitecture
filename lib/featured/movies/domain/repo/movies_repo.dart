import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_detail_entity.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/entities/recammendation_entity.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_movie_details_use_case.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_recammendation_use_case.dart';

abstract class MoviesRepo {
  Future<Either<Failure, List<MoviesEntity>>> getPlayingNow();

  Future<Either<Failure, List<MoviesEntity>>> getPopularListView();

  Future<Either<Failure, List<MoviesEntity>>> getTopRatingListView();

  Future<Either<Failure, MoviesDetailEntity>> getMovieDedails(
    GetMovieDetailsParam param,
  );
  Future<Either<Failure, List<RecammendationEntity>>> getRecammendation(
    GetRecammendationParam param,
  );
}
