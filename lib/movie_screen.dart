import 'package:flutter/material.dart';
import 'movie.dart';

class MovieScreen extends StatelessWidget {
  final Movie movie;
  final Function(Movie)? onFavoritePressed; 

  MovieScreen({required this.movie, this.onFavoritePressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print('MovieScreen onTap: ${movie.title}');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailsScreen(
              movie: movie,
              onFavoritePressed: onFavoritePressed, 
            ),
          ),
        );
      },
      child: Card(
        color: Colors.amber,
        child: Container(
          height: 500,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Hero(
                tag: 'movie_${movie.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                  child: AspectRatio(
                    aspectRatio: 4 / 1,
                    child: Image.network(
                      'https://image.tmdb.org/t/p/w600_and_h900_bestv2/${movie.posterPath}',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MovieDetailsScreen extends StatelessWidget {
  final Movie movie;
  final Function(Movie)? onFavoritePressed;

  MovieDetailsScreen({required this.movie, this.onFavoritePressed});

  @override
  Widget build(BuildContext context) {
    print("Building MovieDetailsScreen for ${movie.title}, isFavorite: ${movie.isFavorite}");

    return Scaffold(
      appBar: AppBar(
        title: Text('Movie Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'movie_${movie.id}',
              child: Image.network(
                'https://image.tmdb.org/t/p/w600_and_h900_bestv2/${movie.posterPath}',
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            IconButton(
              icon: Icon(
                movie.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: () {
                print("Favorite button pressed for ${movie.title}");
                onFavoritePressed?.call(movie);
                movie.isFavorite = !movie.isFavorite;
                print("isFavorite after toggling: ${movie.isFavorite}");

                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailsScreen(
                      movie: movie,
                      onFavoritePressed: onFavoritePressed,
                    ),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('Rating: ${movie.rating.toStringAsFixed(1)}'),
                  Text('Overview: ${movie.overview}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}