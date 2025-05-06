import 'package:dio/dio.dart';
import 'package:movie_app/core/network.dart/api_constant.dart';
import 'package:movie_app/featured/movies/data/models/movies_model.dart';

abstract class MoviesRemoteDataSource {
  Future<List<MoviesModel>> getPlayingNow();

  Future<List<MoviesModel>> getPopularListView();

  Future<List<MoviesModel>> getTopRatingListView();
}

class MoviesRemoteDataSourceImpl implements MoviesRemoteDataSource {
  @override
  Future<List<MoviesModel>> getPlayingNow() async {
    Response respons = await Dio().get(ApiConstance.playingNow);
    List<dynamic> data = respons.data["results"];
    List<MoviesModel> movies =
        data.map((e) => MoviesModel.fromJson(e)).toList();
    return movies;
  }

  @override
  Future<List<MoviesModel>> getPopularListView() async {
    Response respons = await Dio().get(ApiConstance.popularListView);

    List<dynamic> data = respons.data["results"];
    List<MoviesModel> movies =
        data.map((e) => MoviesModel.fromJson(e)).toList();
    return movies;
  }

  @override
  Future<List<MoviesModel>> getTopRatingListView() async {
    Response respons = await Dio().get(ApiConstance.topRatingListView);

    List<dynamic> data = respons.data["results"];
    List<MoviesModel> movies =
        data.map((e) => MoviesModel.fromJson(e)).toList();
    return movies;
  }
}
