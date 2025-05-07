import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movie_app/core/network.dart/api_constant.dart';
import 'package:movie_app/featured/movies/presentation/manger/get_top_rating_list_view_cubit/get_top_rating_list_view_cubit.dart';
import 'package:shimmer/shimmer.dart';

class TopRatingWidget extends StatelessWidget {
  const TopRatingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetTopRatingListViewCubit, GetTopRatingListViewState>(
      builder: (context, state) {
        if (state is GetTopRatingListViewLoading) {
          return SizedBox(
            height: 400.0,
            child: Center(child: CircularProgressIndicator()),
          );
        } else if (state is GetTopRatingListViewSuccess) {
          return FadeIn(
            duration: const Duration(milliseconds: 500),
            child: SizedBox(
              height: 170.0,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: state.movies.length,
                itemBuilder: (context, index) {
                  final movie = state.movies[index];
                  return Container(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: InkWell(
                      onTap: () {
                        /// TODO : NAVIGATE TO  MOVIE DETAILS
                      },
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(8.0),
                        ),
                        child: CachedNetworkImage(
                          width: 120.0,
                          fit: BoxFit.cover,
                          imageUrl: ApiConstance.imageUrl(movie.backdropPath),
                          placeholder:
                              (context, url) => Shimmer.fromColors(
                                baseColor: Colors.grey[850]!,
                                highlightColor: Colors.grey[800]!,
                                child: Container(
                                  height: 170.0,
                                  width: 120.0,
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                          errorWidget:
                              (context, url, error) => const Icon(Icons.error),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        } else if (state is GetTopRatingListViewFailure) {
          return SizedBox(
            height: 400.0,
            child: Center(child: Text(state.errMesage)),
          );
        } else {
          return SizedBox(
            height: 400.0,
            child: Center(child: Text('There is was an error')),
          );
        }
      },
    );
  }
}
