import 'package:flutter/material.dart';
import 'movie.dart';
import 'tmdb_service.dart';

class FavoritesScreen extends StatefulWidget {
  final TmdbService tmdbService;

  FavoritesScreen({required this.tmdbService});

  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    print('init called');
    super.initState();
    // Perform any initialization if needed
  }

  @override
  Widget build(BuildContext context) {
    print("Building FavoritesScreen");
    List<Movie> favoriteMovies = widget.tmdbService.getFavorites();

    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite Movies'),
      ),
      body: ListView.builder(
        itemCount: favoriteMovies.length,
        itemBuilder: (context, index) {
          final movie = favoriteMovies[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              elevation: 4.0,
              color: Colors.amber,
              child: ListTile(
                contentPadding: EdgeInsets.all(8.0),
                title: Text(
                  movie.title,
                  style: TextStyle(color: Colors.black), 
                ),
                subtitle: Text(
                  'Rating: ${movie.rating.toStringAsFixed(1)}', 
                  style: TextStyle(color: Colors.black54), 
                ),
                leading: Image.network(
                  'https://image.tmdb.org/t/p/w600_and_h900_bestv2/${movie.posterPath}',
                  height: 60,
                  width: 60,
                  fit: BoxFit.cover,
                ),
                trailing: IconButton(
                  icon: Icon(
                    movie.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    toggleFavoriteStatus(movie);
                  },
                ),
                onTap: () {
                  _showMovieDetails(movie);
                },
              ),
            ),
          );
        },
      ),
    );
  }

  void toggleFavoriteStatus(Movie movie) {
    widget.tmdbService.toggleFavoriteStatus(movie.id);
    print('Toggled favorite status for ${movie.title}');
    setState(() {});
  }

  void _showMovieDetails(Movie movie) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(movie.title),
          backgroundColor: Colors.amber, 
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.network(
                'https://image.tmdb.org/t/p/w600_and_h900_bestv2/${movie.posterPath}',
                height: 200,
              ),
              SizedBox(height: 8),
              Text(
                'Overview: ${movie.overview}',
                style: TextStyle(color: Colors.black), 
              ),
              SizedBox(height: 8),
              Text(
                'Rating: ${movie.rating.toStringAsFixed(1)}',
                style: TextStyle(color: Colors.black), 
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }
}