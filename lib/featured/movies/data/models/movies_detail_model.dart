import 'package:movie_app/featured/movies/data/models/genres_model.dart';
import 'package:movie_app/featured/movies/domain/entities/movies_detail_entity.dart';

class MoviesDetailModel extends MoviesDetailEntity {
  const MoviesDetailModel({
    required super.backdropPath,
    required super.genres,
    required super.id,
    required super.overview,
    required super.releaseDate,
    required super.runtime,
    required super.title,
    required super.voteAverage,
  });

  factory MoviesDetailModel.fromJson(Map<String, dynamic> json) {
    return MoviesDetailModel(
      backdropPath: json["backdrop_path"],
      genres: List<GenresModel>.from(json["genres"].map((element) => element)),
      id: json["id"],
      overview: json["overview"],
      releaseDate: json["release_date"],
      runtime: json["runtime"],
      title: json["title"],
      voteAverage: json["vote_average"],
    );
  }
}
