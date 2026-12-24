import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'movie.dart';

class SharedPreferencesHelper {
  static const String _favoritesKey = 'favorites';

  static Future<List<Movie>> getFavorites() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String favoritesJson = prefs.getString(_favoritesKey) ?? '[]';
    List<Map<String, dynamic>> favoritesData = List.from(jsonDecode(favoritesJson));
    List<Movie> favorites = favoritesData.map((data) => Movie.fromJson(data)).toList();
    return favorites;
  }

  static Future<void> saveFavorites(List<Movie> favorites) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String favoritesJson = jsonEncode(favorites);
    prefs.setString(_favoritesKey, favoritesJson);
  }
}
