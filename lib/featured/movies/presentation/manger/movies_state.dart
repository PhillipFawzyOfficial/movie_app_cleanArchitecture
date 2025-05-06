import 'package:movie_app/featured/movies/domain/entities/movies_entity.dart';

abstract class MoviesState {}

class MoviesInitial extends MoviesState {}

class MoviesLoading extends MoviesState {}

class MoviesSuccess extends MoviesState {
  final List<MoviesEntity> movies;

  MoviesSuccess({required this.movies});
}

class MoviesFailure extends MoviesState {
  final String errMesage;

  MoviesFailure({required this.errMesage});
}
