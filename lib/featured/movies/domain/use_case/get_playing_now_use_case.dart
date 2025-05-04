import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';
import 'package:movie_app/featured/movies/domain/repo/movies_repo.dart';

class GetPlayingNowUseCase {
  final MoviesRepo moviesRepo;

  GetPlayingNowUseCase({required this.moviesRepo});

  Future<List<MoviesEntity>> excute() async {
    return await moviesRepo.getPlayingNow();
  }
}
