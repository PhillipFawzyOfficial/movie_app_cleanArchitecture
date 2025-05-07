part of 'get_playing_now_cubit.dart';

sealed class GetPlayingNowState extends Equatable {
  const GetPlayingNowState();

  @override
  List<Object> get props => [];
}

class PlayNowMoviesInitial extends GetPlayingNowState {}

class PlayNowMoviesLoading extends GetPlayingNowState {}

class PlayNowMoviesSuccess extends GetPlayingNowState {
  final List<MoviesEntity> movies;

  const PlayNowMoviesSuccess({required this.movies});
}

class PlayNowMoviesFailure extends GetPlayingNowState {
  final String errMesage;

  const PlayNowMoviesFailure({required this.errMesage});
}
