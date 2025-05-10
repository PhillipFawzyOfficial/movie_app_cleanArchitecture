class ApiConstance {
  static const baseUrl = 'https://api.themoviedb.org/3';
  static const apiKey = 'c3435cfe40aeb079689227d82bf921d3';

  static const playingNow =
      '${ApiConstance.baseUrl}/movie/now_playing?api_key=${ApiConstance.apiKey}';
  static const popularListView =
      '${ApiConstance.baseUrl}/movie/popular?api_key=${ApiConstance.apiKey}';
  static const topRatingListView =
      '${ApiConstance.baseUrl}/movie/top_rated?api_key=${ApiConstance.apiKey}';
  static movieDetails(int movieId) =>
      '${ApiConstance.baseUrl}/movie/$movieId?api_key=${ApiConstance.apiKey}';
  static recammendation(int movieId) =>
      '${ApiConstance.baseUrl}/movie/$movieId/recommendations?api_key=${ApiConstance.apiKey}';

  static const String baseImageUrl = 'https://image.tmdb.org/t/p/w500';

  static String imageUrl(String path) => '$baseImageUrl$path';
}
