import 'package:flutter/material.dart';
import 'tmdb_service.dart';
import 'movie_screen.dart';
import 'movie.dart';

class MovieGrid extends StatefulWidget {
  final TmdbService tmdbService;

  MovieGrid({required this.tmdbService});

  @override
  _MovieGridState createState() => _MovieGridState();
}

class _MovieGridState extends State<MovieGrid> {

  TextEditingController userInputController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: userInputController,
            decoration: InputDecoration(
              labelText: 'Enter your favorite movie',
              labelStyle: TextStyle(color: Colors.white),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.amber),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.amber),
              ),
            ),
            style: TextStyle(color: Colors.white),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            _fetchAndShowRecommendations();
          },
          child: Text('Get Recommendations'),
          style: ElevatedButton.styleFrom(
            primary: Colors.amber,
          ),
        ),
        Expanded(
          child: FutureBuilder<List<Movie>>(
            future: widget.tmdbService.getRecommendedMovies(
              userInput: userInputController.text,
            ),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Text('No recommendations available');
              } else {
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8.0,
                    mainAxisSpacing: 8.0,
                    childAspectRatio: 2.0,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final movie = snapshot.data![index];
                    return GestureDetector(
                      onTap: () {
                        _showMovieDetails(movie);
                      },
                      child: MovieScreen(
                        movie: movie,
                        onFavoritePressed: (Movie movie) {
                          _toggleFavoriteStatus(movie);
                        },
                      ),
                    );
                  },
                );
              }
            },
          ),
        ),
      ],
    );
  }

  void _toggleFavoriteStatus(Movie movie) {
    widget.tmdbService.toggleFavoriteStatus(movie.id);
    setState(() {});
  }

  void _fetchAndShowRecommendations() {
    setState(() {});
  }

  void _showMovieDetails(Movie movie) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(movie.title),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.network(
                'https://image.tmdb.org/t/p/w600_and_h900_bestv2/${movie.posterPath}', 
                height: 200,
              ),
              SizedBox(height: 8),
              Text('Overview: ${movie.overview}'),
              SizedBox(height: 8),
              Text('Rating: ${movie.rating}'),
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
