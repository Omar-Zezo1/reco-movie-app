import 'package:flutter/material.dart';
import 'movie_grid.dart';
import 'favorite_screen.dart';
import 'tmdb_service.dart';

class RecoApp extends StatelessWidget {
  final TmdbService tmdbService = TmdbService();

  Widget build1(BuildContext context) {
    return MovieGrid(tmdbService: tmdbService);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reco App',
      theme: ThemeData(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.amber,
        ),
        textTheme: TextTheme(
          bodyText1: TextStyle(color: Colors.white),
          bodyText2: TextStyle(color: Colors.white),
          headline6: TextStyle(color: Colors.white),
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.amber),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => Scaffold(
          appBar: AppBar(
            title: Text('Movie Recommendations'),
            actions: [
              IconButton(
                icon: Icon(Icons.favorite),
                onPressed: () {
                  Navigator.pushNamed(context, '/favorites');
                },
              ),
            ],
          ),
          body: build1(context),
        ),
        '/favorites': (context) => FavoritesScreen(tmdbService: tmdbService),
      },
    );
  }
}

