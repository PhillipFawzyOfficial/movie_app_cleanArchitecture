part of 'get_top_rating_list_view_cubit.dart';

sealed class GetTopRatingListViewState extends Equatable {
  const GetTopRatingListViewState();

  @override
  List<Object> get props => [];
}

final class GetTopRatingListViewInitial extends GetTopRatingListViewState {}

final class GetTopRatingListViewLoading extends GetTopRatingListViewState {}

final class GetTopRatingListViewSuccess extends GetTopRatingListViewState {
  final List<MoviesEntity> movies;

  const GetTopRatingListViewSuccess({required this.movies});
}

final class GetTopRatingListViewFailure extends GetTopRatingListViewState {
  final String errMesage;

  const GetTopRatingListViewFailure({required this.errMesage});
}
