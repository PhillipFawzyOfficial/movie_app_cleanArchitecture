part of 'get_playing_now_cubit.dart';

sealed class GetPlayingNowState extends Equatable {
  const GetPlayingNowState();

  @override
  List<Object> get props => [];
}

class MoviesInitial extends GetPlayingNowState {}

class MoviesLoading extends GetPlayingNowState {}

class MoviesSuccess extends GetPlayingNowState {
  final List<MoviesEntity> movies;

  const MoviesSuccess({required this.movies});
}

class MoviesFailure extends GetPlayingNowState {
  final String errMesage;

  const MoviesFailure({required this.errMesage});
}
