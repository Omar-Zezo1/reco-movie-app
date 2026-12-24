# Reco — Movie Discovery App (Flutter)

A small Flutter app that turns a movie search into personalised suggestions using the [TMDB](https://www.themoviedb.org/) API. Mobile Programming term project, Abdullah Gül University, 2024.

## Features

- **Search → recommendations:** searches TMDB for a title, takes the top match and loads its `/movie/{id}/recommendations`.
- **Poster grid:** 2-column grid of recommended movies from the search.
- **Details:** poster, rating and overview for each movie.
- **Favorites:** saved locally with `shared_preferences`, persist across launches, own favorites tab with a detail pop-up.

## Screenshots

| Search | Recommendations | Details |
|---|---|---|
| ![Search](docs/screenshots/1.png) | ![Recommendations](docs/screenshots/2.png) | ![Details](docs/screenshots/3.png) |

| Details (2) | Favorites | Favorites pop-up |
|---|---|---|
| ![Details](docs/screenshots/4.png) | ![Favorites](docs/screenshots/5.png) | ![Favorites pop-up](docs/screenshots/6.png) |

## Run

This repo does not ship an API key. Get a free TMDB API key and pass it at build time:

```bash
flutter pub get
flutter run --dart-define=TMDB_API_KEY=your_key_here
```

## Structure

```
lib/
  main.dart            entry point
  movie_app.dart       app shell + navigation
  movie.dart           model
  tmdb_service.dart    API calls (search, recommendations)
  movie_grid.dart      poster grid widget
  movie_screen.dart    detail screen
  favorite_screen.dart favorites list
  favorite_storage.dart shared_preferences persistence
```
