import 'package:movie_app/featured/home/domain/entities/home_entity.dart';

abstract class HomeRepo {
  Future<List<HomeEntity>> getPlayingNow();

  Future<List<HomeEntity>> getPopularListView();

  Future<List<HomeEntity>> getTopRatingListView();
}
