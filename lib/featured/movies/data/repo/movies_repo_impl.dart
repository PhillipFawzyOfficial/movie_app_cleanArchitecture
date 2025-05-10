import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/featured/movies/data/data_source/movies_remote_data_source.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_detail_entity.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/entities/recammendation_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_movie_details_use_case.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_recammendation_use_case.dart';

class MoviesRepoImpl implements MoviesRepo {
  final MoviesRemoteDataSource moviesRemoteDataSource;

  MoviesRepoImpl({required this.moviesRemoteDataSource});

  @override
  Future<Either<Failure, List<MoviesEntity>>> getPlayingNow() async {
    final result = await moviesRemoteDataSource.getPlayingNow();
    try {
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<MoviesEntity>>> getPopularListView() async {
    final result = await moviesRemoteDataSource.getPopularListView();
    try {
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<MoviesEntity>>> getTopRatingListView() async {
    final result = await moviesRemoteDataSource.getTopRatingListView();
    try {
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, MoviesDetailEntity>> getMovieDedails(
    GetMovieDetailsParam param,
  ) async {
    final result = await moviesRemoteDataSource.getMoviesDetails(param);
    try {
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<RecammendationEntity>>> getRecammendation(
    GetRecammendationParam param,
  ) async {
    final result = await moviesRemoteDataSource.getRecammendation(param);

    try {
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
