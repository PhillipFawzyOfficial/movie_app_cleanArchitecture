import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/use_case/base_use_case.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_detail_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';

class GetMovieDetailsUseCase
    extends BaseUseCase<List<MoviesDetailEntity>, GetMovieDetailsParam> {
  final MoviesRepo moviesRepo;

  GetMovieDetailsUseCase({required this.moviesRepo});
  @override
  Future<Either<Failure, List<MoviesDetailEntity>>> call(
    GetMovieDetailsParam param,
  ) async {
    return await moviesRepo.getMovieDedails();
  }
}

class GetMovieDetailsParam extends Equatable {
  final int moviesId;

  const GetMovieDetailsParam({required this.moviesId});

  @override
  List<Object?> get props => [moviesId];
}
