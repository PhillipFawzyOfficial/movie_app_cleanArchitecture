import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';

class GetPopularListViewUseCase {
  final MoviesRepo moviesRepo;

  GetPopularListViewUseCase({required this.moviesRepo});
  Future<Either<Failure, List<MoviesEntity>>> excute() async {
    return await moviesRepo.getPopularListView();
  }
}
