import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';

class GetTopRatingListViewUseCase {
  final MoviesRepo moviesRepo;

  GetTopRatingListViewUseCase({required this.moviesRepo});

  Future<List<MoviesEntity>> excute() async {
    return await moviesRepo.getTopRatingListView();
  }
}
