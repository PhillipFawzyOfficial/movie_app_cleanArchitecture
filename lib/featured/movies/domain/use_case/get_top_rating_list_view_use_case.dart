import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/use_case/base_use_case.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';

class GetTopRatingListViewUseCase
    extends BaseUseCase<List<MoviesEntity>, NoParam> {
  final MoviesRepo moviesRepo;

  GetTopRatingListViewUseCase({required this.moviesRepo});

  @override
  Future<Either<Failure, List<MoviesEntity>>> call(NoParam param) async {
    return await moviesRepo.getTopRatingListView();
  }
}
