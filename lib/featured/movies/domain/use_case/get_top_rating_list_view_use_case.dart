import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';

class GetTopRatingListViewUseCase {
  final MoviesRepo moviesRepo;

  GetTopRatingListViewUseCase({required this.moviesRepo});

  Future<Either<Failure, List<MoviesEntity>>> excute() async {
    return await moviesRepo.getTopRatingListView();
  }
}
