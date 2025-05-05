class ApiConstant {
  static const baseUrl = 'https://api.themoviedb.org/3';
  static const apiKey = 'c3435cfe40aeb079689227d82bf921d3';

  static const playingNow =
      '${ApiConstant.baseUrl}/movie/now_playing?api_key=${ApiConstant.apiKey}';
  static const popularListView =
      '${ApiConstant.baseUrl}/movie/popular?api_key=${ApiConstant.apiKey}';
  static const topRatingListView =
      '${ApiConstant.baseUrl}/movie/top_rated?api_key=${ApiConstant.apiKey}';
}
