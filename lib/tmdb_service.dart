import 'dart:convert';
import 'package:http/http.dart' as http;
import 'favorite_storage.dart';
import 'movie.dart';

class TmdbService {
  // Supply at build/run time: flutter run --dart-define=TMDB_API_KEY=your_key
  static const apiKey = String.fromEnvironment('TMDB_API_KEY');
  static const baseUrl = 'https://api.themoviedb.org/3';

  List<Movie> favoriteMovies = [];
  List<Movie> recommendations = [];

  // Constructor to load favorites when the service is created
  TmdbService() {
    _loadFavorites();
  }

  Future<List<Movie>> getRecommendedMovies({String? userInput}) async {
    final searchResponse = await http.get(
      Uri.parse('$baseUrl/search/movie?api_key=$apiKey&query=$userInput'),
    );

    if (searchResponse.statusCode == 200) {
      final List<dynamic> searchData =
          json.decode(searchResponse.body)['results'];

      if (searchData.isNotEmpty) {
        final topMatch = searchData[0];

        final recommendationsResponse = await http.get(
          Uri.parse(
              '$baseUrl/movie/${topMatch['id']}/recommendations?api_key=$apiKey'),
        );

        if (recommendationsResponse.statusCode == 200) {
          final List<dynamic> recommendationsData =
              json.decode(recommendationsResponse.body)['results'];

          recommendations = [];
          for (var movieData in recommendationsData) {
            final int id = movieData['id'];
            final double rating = await getMovieRating(id);

            recommendations.add(
              Movie(
                id: id,
                title: movieData['title'],
                overview: movieData['overview'],
                posterPath: movieData['poster_path'],
                rating: rating,
                isFavorite: favoriteMovies.any((movie) => movie.id == id),
              ),
            );
          }

          return recommendations;
        } else {
          throw Exception('Failed to load recommended movies');
        }
      } else {
        throw Exception('No search results available');
      }
    } else {
      throw Exception('Failed to perform search');
    }
  }

  Future<double> getMovieRating(int movieId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/$movieId?api_key=$apiKey'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return data['vote_average']?.toDouble() ?? 0.0;
    } else {
      throw Exception('Failed to load movie rating');
    }
  }

  Future<void> toggleFavoriteStatus(int movieId) async {
    final index = favoriteMovies.indexWhere((movie) => movie.id == movieId);

    if (index != -1) {
      recommendations[index].isFavorite = !recommendations[index].isFavorite;
    }

    final favoriteIndex =
        favoriteMovies.indexWhere((movie) => movie.id == movieId);

    if (favoriteIndex == -1) {
      favoriteMovies
          .add(recommendations.firstWhere((movie) => movie.id == movieId));
      print('Added to favorites. Favorites: $favoriteMovies');
    } else {
      favoriteMovies.removeAt(favoriteIndex);
      print('Removed from favorites. Favorites: $favoriteMovies');
    }

    await _saveFavorites();
  }

  Future<void> _saveFavorites() async {
    await SharedPreferencesHelper.saveFavorites(favoriteMovies);
  }

  void _loadFavorites() async {
    favoriteMovies = await SharedPreferencesHelper.getFavorites();
  }

  List<Movie> getFavorites() {
    return List.from(favoriteMovies);
  }
}
