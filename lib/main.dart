import 'package:flutter/material.dart';

import 'package:movie_app/core/services/service_locator.dart';
import 'package:movie_app/featured/movies/presentation/view/movies_screen.dart';

void main() {
  runApp(const MoviesApp());
  ServiceLocator().init();
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData.dark();
    return const MaterialApp(home: MainMoviesScreen());
  }
}
