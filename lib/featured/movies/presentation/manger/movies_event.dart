import 'package:equatable/equatable.dart';

abstract class MoviesEvent extends Equatable {
  const MoviesEvent();
  @override
  List<Object?> get props => [];
}

class GetPlayingNow extends MoviesEvent {}

class GetpopularListView extends MoviesEvent {}

class GetTopRatingListView extends MoviesEvent {}
