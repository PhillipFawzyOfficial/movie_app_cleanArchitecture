import 'package:movie_app/featured/movies/domain/entities/recammendation_entity.dart';

class RecammendationModel extends RecammendationEntity {
  const RecammendationModel({required super.id, required super.backdropPath});

  factory RecammendationModel.fromJson(Map<String, dynamic> json) {
    return RecammendationModel(
      id: json["id"],
      backdropPath: json["backdrop_path"],
    );
  }
}
