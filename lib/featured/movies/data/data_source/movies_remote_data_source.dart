import 'package:dio/dio.dart';
import 'package:movie_app/core/network.dart/api_constant.dart';
import 'package:movie_app/featured/movies/data/models/movies_detail_model.dart';
import 'package:movie_app/featured/movies/data/models/movies_model.dart';
import 'package:movie_app/featured/movies/data/models/recammendation_model.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_movie_details_use_case.dart';
import 'package:movie_app/featured/movies/domain/use_case/get_recammendation_use_case.dart';

abstract class MoviesRemoteDataSource {
  Future<List<MoviesModel>> getPlayingNow();

  Future<List<MoviesModel>> getPopularListView();

  Future<List<MoviesModel>> getTopRatingListView();

  Future<MoviesDetailModel> getMoviesDetails(GetMovieDetailsParam param);
  Future<List<RecammendationModel>> getRecammendation(
    GetRecammendationParam param,
  );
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

  @override
  Future<MoviesDetailModel> getMoviesDetails(GetMovieDetailsParam prama) async {
    Response response = await Dio().get(
      ApiConstance.movieDetails(prama.moviesId),
    );
    final data = response.data;
    MoviesDetailModel moviesDetail = MoviesDetailModel.fromJson(data);
    return moviesDetail;
  }

  @override
  Future<List<RecammendationModel>> getRecammendation(
    GetRecammendationParam param,
  ) async {
    Response respons = await Dio().get(
      ApiConstance.recammendation(param.moviesId),
    );

    List<dynamic> data = respons.data["results"];
    List<RecammendationModel> recammendationEntity =
        data.map((e) => RecammendationModel.fromJson(e)).toList();
    return recammendationEntity;
  }
}
